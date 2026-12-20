import 'features/post/data/post_store.dart';
import 'features/adhan_scene/presentation/adhan_scene_screen.dart';
import 'dart:async';
import 'package:device_preview/device_preview.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:provider/provider.dart';

import 'core/error/error_handler.dart';
import 'core/notifications/background_refresh.dart';
import 'core/notifications/notification_coordinator.dart';
import 'core/providers/locale_provider.dart';
import 'core/providers/theme_provider.dart';
import 'core/season/season_service.dart';
import 'core/theme/season_theme.dart';
import 'core/services/notification_service.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/app_logger.dart';
import 'core/navigation/app_navigator.dart';
import 'core/services/telemetry.dart';
import 'features/rajab/presentation/rajab_intro.dart';
import 'features/widgets/data/widget_sync_service.dart';
import 'features/bushra/data/bushra_life.dart';
import 'core/widgets/adhan_banner_host.dart';
import 'features/azkar/presentation/providers/azkar_provider.dart';
import 'features/radio/presentation/providers/radio_provider.dart';
import 'features/splash/presentation/screens/splash_screen.dart';
import 'l10n/app_localizations.dart';

Future<void> main() async {
  // Everything runs inside one guarded zone: no uncaught error can leave a white/frozen screen.
  await runZonedGuarded<Future<void>>(() async {
    WidgetsFlutterBinding.ensureInitialized();
    AppErrorHandler.install();
    // Every logged error also goes to the local black-box (+ Crashlytics when you plug it in).
    AppLogger.onError = Telemetry.recordError;
    Telemetry.log('app_start');

    // Each start-up step is isolated: a failure in one must never block the app.
    await _safe('JustAudioBackground', () => JustAudioBackground.init(
          androidNotificationChannelId: 'com.app.boshra.channel.audio',
          androidNotificationChannelName: 'Audio playback',
          androidNotificationOngoing: true,
        ));
    await _safe('NotificationService', () => NotificationService().init());
    await _safe('BackgroundRefresh', () => BackgroundRefresh.init());
    // Was the app launched by tapping the Adhan notification? → open the Adhan scene directly (no splash).
    await _safe('ColdRoute', () async {
      await AppRoutes.captureColdStart();
    });
    final coldAdhan = AppRoutes.takeColdAdhan();
    await _safe('WidgetSync', () => WidgetSyncService.init());
    unawaited(_safe('BushraLife', () => BushraLifeStore.instance.init())); // never delays the first frame
    unawaited(_safe('BushraPost', () => PostStore.instance.init())); // offline-first; contacts the server only after the user agreed

    WidgetsBinding.instance.addObserver(NotificationLifecycleObserver());
    // Re-build and re-arm every notification on EVERY process start (update / reinstall / run),
    // forced and independent of the first screen. Never blocks the first frame.
    unawaited(_safe('NotificationStart', () => NotificationCoordinator.instance.onAppStart()));

    runApp(DevicePreview(
      // Only for desktop/web debugging – never in a release build.
      enabled: kDebugMode && kIsWeb,
      builder: (context) => MyApp(coldAdhan: coldAdhan),
    ));
  }, (error, stack) => AppLogger.e('Zone', error, stack));
}

Future<void> _safe(String name, Future<void> Function() job) async {
  try {
    await job().timeout(const Duration(seconds: 8));
  } catch (e, s) {
    AppLogger.e('Startup', e, s, '$name failed');
  }
}

class MyApp extends StatelessWidget {
  /// Prayer index (0–4, or -1 = from the clock) when the app was launched by the Adhan notification.
  final int? coldAdhan;
  const MyApp({super.key, this.coldAdhan});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => LocaleProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
        ChangeNotifierProvider(create: (_) => SeasonProvider()),
        ChangeNotifierProvider(create: (_) => AzkarProvider()),
        ChangeNotifierProvider(create: (_) => RadioProvider()),
      ],
      child: Consumer3<LocaleProvider, ThemeProvider, SeasonProvider>(
        builder: (context, localeProvider, themeProvider, season, child) {
          return MaterialApp(
            onGenerateTitle: (ctx) => AppLocalizations.of(ctx)?.appTitle ?? 'Boshra',
            // Seasonal look (Rajab): same identity, night-blue leaning surfaces + moon-gold accent.
            theme: SeasonTheme.apply(AppTheme.lightTheme, season.occasion),
            darkTheme: SeasonTheme.apply(AppTheme.darkTheme, season.occasion),
            navigatorKey: appNavigatorKey,
            debugShowCheckedModeBanner: false,
            themeMode: themeProvider.themeMode,
            localizationsDelegates: const [
              AppLocalizations.delegate,
              GlobalMaterialLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
            ],
            supportedLocales: AppLocalizations.supportedLocales,
            locale: localeProvider.locale,
            // AdhanBannerHost = in-app Adhan banner (above every screen).
            // RajabIntroHost = the one-time "crescent of Rajab appeared" scene (overlay above every screen).
            builder: (context, child) => RajabIntroHost(
              child: AdhanBannerHost(child: DevicePreview.appBuilder(context, child)),
            ),
            home: coldAdhan != null
                ? AdhanSceneScreen(prayerIndex: coldAdhan!, coldStart: true)
                : const SplashScreen(),
          );
        },
      ),
    );
  }
}
