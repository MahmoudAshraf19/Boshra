import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:provider/provider.dart';
import '../../features/adhan_scene/presentation/adhan_scene_screen.dart';
import '../../features/azkar/presentation/providers/azkar_provider.dart';
import '../../features/azkar/presentation/screens/azkar_details_screen.dart';
import '../../features/astro/presentation/screens/moon_screen.dart';
import '../../features/astro/presentation/screens/qibla_shadow_screen.dart';
import '../../features/gratitude/presentation/screens/gratitude_screen.dart';
import '../../features/letters/presentation/screens/letters_screen.dart';
import '../../features/hifz/presentation/screens/hifz_home_screen.dart';
import '../../features/post/presentation/post_screen.dart';
import '../../features/hifz/presentation/screens/hifz_learn_screen.dart';
import '../../features/hifz/presentation/screens/hifz_review_screen.dart';
import '../../features/quran/presentation/screens/khatma_screen.dart';
import '../../features/rajab/presentation/rajab_screen.dart';
import '../../features/story/presentation/screens/hijri_story_screen.dart';
import '../../features/tracker/presentation/screens/prayer_garden_screen.dart';
import '../../features/tracker/presentation/screens/prayer_tracker_screen.dart';
import '../../features/tracker/presentation/screens/weekly_summary_screen.dart';
import '../../features/zakat/presentation/screens/zakat_screen.dart';
import '../services/adhan_native_service.dart';
import '../services/telemetry.dart';

/// Root navigator, so a notification tap can open the right screen from anywhere.
final GlobalKey<NavigatorState> appNavigatorKey = GlobalKey<NavigatorState>();

/// Opens the screen a notification asked for.
///   azkar:morning | azkar:evening | azkar:sleep | azkar:after   → that dhikr category
///   adhan | adhan:<0-4>   → the Adhan scene (sheikh, Bushra and Noor)
///   weekly   → weekly summary    zakat → zakat calculator    tracker → prayer tracker
///   garden   → the full prayer garden
///
/// Taps that arrive before the main screen is ready (cold start, splash, onboarding) are kept
/// and opened as soon as [markReady] is called.
class AppRoutes {
  AppRoutes._();

  static bool _ready = false;
  static String? _pending;
  static bool _coldCaptured = false;
  static String? _cold;

  /// Reads (ONCE) the route of the notification that launched the app. Called from `main()` before
  /// `runApp`, so an Adhan notification can open the Adhan scene directly – with no splash.
  static Future<String?> captureColdStart() async {
    if (_coldCaptured) return _cold;
    _coldCaptured = true;
    var cold = await AdhanNativeService.instance.launchRoute();
    if (cold == null && !kIsWeb && Platform.isIOS) {
      // iOS cold start: the app was launched by tapping a notification that carries a route.
      try {
        final d = await FlutterLocalNotificationsPlugin().getNotificationAppLaunchDetails();
        if (d?.didNotificationLaunchApp ?? false) cold = d?.notificationResponse?.payload;
      } catch (_) {}
    }
    _cold = cold;
    return cold;
  }

  /// `adhan` → -1 (work the prayer out from the clock) · `adhan:2` → 2 · anything else → null.
  static int? adhanIndexOf(String route) {
    if (route == 'adhan') return -1;
    if (route.startsWith('adhan:')) return int.tryParse(route.substring(6)) ?? -1;
    return null;
  }

  /// If the app was launched by the Adhan notification: the prayer index (and the route is consumed,
  /// so the main layout does not open it a second time). Otherwise null (other routes are kept).
  static int? takeColdAdhan() {
    final r = _cold;
    if (r == null) return null;
    final idx = adhanIndexOf(r);
    if (idx == null) return null;
    _cold = null;
    return idx;
  }

  static Route<void> adhanSceneRoute(int prayerIndex) => PageRouteBuilder<void>(
        transitionDuration: const Duration(milliseconds: 420),
        reverseTransitionDuration: const Duration(milliseconds: 300),
        pageBuilder: (_, __, ___) => AdhanSceneScreen(prayerIndex: prayerIndex),
        transitionsBuilder: (_, a, __, child) =>
            FadeTransition(opacity: CurvedAnimation(parent: a, curve: Curves.easeOut), child: child),
      );

  /// Called by the main layout once it is on screen: flushes a cold-start route.
  static Future<void> markReady() async {
    _ready = true;
    final cold = await captureColdStart();
    _cold = null;
    final r = _pending ?? cold;
    _pending = null;
    if (r != null && r.isNotEmpty) await handle(r);
  }

  static Future<void> handle(String route) async {
    if (route.isEmpty) return;
    if (!_ready) {
      _pending = route;
      return;
    }
    final nav = appNavigatorKey.currentState;
    final ctx = appNavigatorKey.currentContext;
    if (nav == null || ctx == null) {
      _pending = route;
      return;
    }
    Telemetry.log('notif_route', {'route': route});
    try {
      final adhanIdx = adhanIndexOf(route);
      if (adhanIdx != null) {
        // Adhan notification / banner tapped: the Adhan scene (once – never stacked).
        if (!AdhanSceneScreen.isOpen) nav.push(adhanSceneRoute(adhanIdx));
      } else if (route.startsWith('azkar:')) {
        await _openAzkar(nav, ctx, route.substring(6));
      } else if (route == 'weekly') {
        nav.push(MaterialPageRoute(builder: (_) => const WeeklySummaryScreen()));
      } else if (route == 'zakat') {
        nav.push(MaterialPageRoute(builder: (_) => const ZakatScreen()));
      } else if (route == 'gratitude') {
        nav.push(MaterialPageRoute(builder: (_) => const GratitudeScreen()));
      } else if (route == 'khatma') {
        nav.push(MaterialPageRoute(builder: (_) => const KhatmaScreen()));
      } else if (route == 'hifz') {
        nav.push(MaterialPageRoute(builder: (_) => const HifzHomeScreen()));
      } else if (route == 'hifz:review') {
        nav.push(MaterialPageRoute(builder: (_) => const HifzHomeScreen()));
        nav.push(MaterialPageRoute(builder: (_) => const HifzReviewScreen()));
      } else if (route == 'hifz:learn') {
        nav.push(MaterialPageRoute(builder: (_) => const HifzHomeScreen()));
        nav.push(MaterialPageRoute(builder: (_) => const HifzLearnScreen()));
      } else if (route == 'letters' || route.startsWith('letters:')) {
        final id = route.startsWith('letters:') ? int.tryParse(route.substring(8)) : null;
        nav.push(MaterialPageRoute(builder: (_) => LettersScreen(openLetterId: id)));
      } else if (route == 'post' || route.startsWith('post:')) {
        // a letter from a stranger arrived (push) → Bushra's Post, straight to the letter
        nav.push(MaterialPageRoute(builder: (_) => const PostScreen(openInbox: true)));
      } else if (route == 'qiblashadow') {
        nav.push(MaterialPageRoute(builder: (_) => const QiblaShadowScreen()));
      } else if (route == 'moon') {
        nav.push(MaterialPageRoute(builder: (_) => const MoonScreen()));
      } else if (route == 'story') {
        nav.push(MaterialPageRoute(builder: (_) => const HijriStoryScreen()));
      } else if (route == 'garden') {
        nav.push(MaterialPageRoute(builder: (_) => const PrayerGardenScreen()));
      } else if (route == 'tracker') {
        nav.push(MaterialPageRoute(builder: (_) => const PrayerTrackerScreen()));
      } else if (route == 'rajab') {
        nav.push(MaterialPageRoute(builder: (_) => const RajabScreen()));
      }
    } catch (_) {}
  }

  static Future<void> _openAzkar(NavigatorState nav, BuildContext ctx, String which) async {
    final (ar, en) = switch (which) {
      'morning' => ('أذكار الصباح', 'Morning'),
      'evening' => ('أذكار المساء', 'Evening'),
      'sleep' => ('أذكار النوم', 'Sleep'),
      _ => ('الأذكار بعد السلام من الصلاة', 'Prayer'),
    };
    final provider = Provider.of<AzkarProvider>(ctx, listen: false);
    if (provider.groupedAzkar.isEmpty && !provider.isLoading) {
      await provider.loadAzkar(ctx);
    }
    var key = ar;
    if (!provider.groupedAzkar.containsKey(ar)) {
      final hit = provider.groupedAzkar.keys
          .where((k) => k.toLowerCase().contains(en.toLowerCase()) || k.contains(ar));
      if (hit.isNotEmpty) {
        key = hit.first;
      } else if (provider.groupedAzkar.isNotEmpty) {
        key = provider.groupedAzkar.keys.first;
      }
    }
    nav.push(MaterialPageRoute(builder: (_) => AzkarDetailsScreen(categoryName: key)));
  }
}
