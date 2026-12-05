import '../../../permissions/presentation/permission_gate.dart';
import 'package:flutter/material.dart';
import '../../../../core/navigation/app_navigator.dart';
import '../../../../core/services/rating_prompt.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../home/presentation/screens/home_screen.dart';
import '../../../quran/presentation/screens/quran_screen.dart';
import '../../../azkar/presentation/screens/azkar_screen.dart';
import '../../../radio/presentation/screens/radio_screen.dart';
import '../../../more/presentation/screens/more_screen.dart';
import '../widgets/startup_location_dialog.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/services/location_service.dart';
import 'package:flutter/services.dart';
import 'package:boshra/features/home/presentation/controllers/home_controller.dart';
import '../../../quran/data/reader_settings.dart';

class MainLayoutScreen extends StatefulWidget {
  const MainLayoutScreen({super.key});

  /// Returns true if the user recently chose "Later" / "Not now" for location (7-day quiet period).
  static bool isLocationPromptDeferred(SharedPreferences prefs, {DateTime? now}) {
    final ts = prefs.getInt('location_prompt_deferred_at');
    if (ts == null) return false;
    final current = now ?? DateTime.now();
    return current.difference(DateTime.fromMillisecondsSinceEpoch(ts)) < const Duration(days: 7);
  }

  @override
  State<MainLayoutScreen> createState() => _MainLayoutScreenState();
}

class _MainLayoutScreenState extends State<MainLayoutScreen> with WidgetsBindingObserver {
  static bool _hasShownLocationDialog = false;
  int _currentIndex = 0;
  DateTime? _lastBackPressTime;

  late final List<Widget> _screens = [
    HomeScreen(
      onTabChange: (index) {
        setState(() {
          _currentIndex = index;
        });
      },
    ),
    const QuranScreen(),
    const AzkarScreen(),
    const RadioScreen(),
    const MoreScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _startupChecks();
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// Back from Settings / another app: permission or GPS may have changed → refresh
  /// location + prayer times + notifications (throttled inside the controller).
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      HomeController.instance?.onAppResumed();
      // e.g. user opens the app right after an Adhan that played correctly
      Future.delayed(const Duration(seconds: 4), () {
        if (mounted) RatingPrompt.maybeAsk(context);
      });
    }
  }

  /// 1) location dialog (if needed)  2) notification / alarm / battery setup.
  Future<void> _startupChecks() async {
    await RatingPrompt.recordOpen();
    await _checkLocationPermission();
    if (!mounted) return;
    await PermissionGate.maybeShow(context);
    // Open the screen a tapped notification asked for (azkar / weekly summary / zakat…).
    AppRoutes.markReady();
    // After the setup flow, a few seconds later; never in the first days (see RatingPrompt).
    Future.delayed(const Duration(seconds: 6), () {
      if (mounted) RatingPrompt.maybeAsk(context);
    });
  }

  Future<void> _checkLocationPermission() async {
    if (_hasShownLocationDialog) return;
    // The user chose a city by hand → no GPS needed, never nag.
    if (await LocationService().isManual()) {
      _hasShownLocationDialog = true;
      return;
    }
    // Respect the user's "Later" choice from Onboarding or previous dialog (7-day quiet window).
    final prefs = await SharedPreferences.getInstance();
    if (MainLayoutScreen.isLocationPromptDeferred(prefs)) {
      _hasShownLocationDialog = true;
      return;
    }

    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    LocationPermission permission = await Geolocator.checkPermission();

    if (!serviceEnabled || permission == LocationPermission.denied || permission == LocationPermission.deniedForever) {
      _hasShownLocationDialog = true;
      
      // Fetch saved location if exists
      String? savedLocationName;
      try {
        final lat = prefs.getDouble('last_latitude');
        final lng = prefs.getDouble('last_longitude');
        if (lat != null && lng != null) {
          savedLocationName = await LocationService().getLocationName(lat, lng);
        }
      } catch (e) {
        debugPrint('Error fetching saved location for dialog: $e');
      }

      if (mounted) {
        await showDialog(
          context: context,
          barrierDismissible: true,
          builder: (context) => StartupLocationDialog(
            savedLocationName: savedLocationName,
            onAllow: () {
              HomeController.instance?.refreshData();
            },
          ),
        );
      }
    } else {
      _hasShownLocationDialog = true;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (didPop) return;

        // 0) Quran focus mode: the first back press just brings the bars back
        if (ReaderSettings.focus.value) {
          ReaderSettings.focus.value = false;
          return;
        }

        // 1) If on another tab, return to home tab first
        if (_currentIndex != 0) {
          setState(() {
            _currentIndex = 0;
          });
          return;
        }

        // 2) If already on home tab, require double back press to exit
        final now = DateTime.now();
        if (_lastBackPressTime == null ||
            now.difference(_lastBackPressTime!) > const Duration(seconds: 2)) {
          _lastBackPressTime = now;
          final message = AppLocalizations.of(context)!.pressBackAgainToExit;

          ScaffoldMessenger.of(context).hideCurrentSnackBar();
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(
                message,
                textAlign: TextAlign.center,
                style: const TextStyle(fontWeight: FontWeight.w600),
              ),
              duration: const Duration(seconds: 2),
              behavior: SnackBarBehavior.floating,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              margin: const EdgeInsets.only(bottom: 24, left: 48, right: 48),
            ),
          );
          return;
        }

        // Double press within 2 seconds -> exit application
        SystemNavigator.pop();
      },
      child: Scaffold(
        body: IndexedStack(
          index: _currentIndex,
          children: _screens,
        ),
        bottomNavigationBar: ValueListenableBuilder<bool>(
          valueListenable: ReaderSettings.focus,
          builder: (context, focus, child) =>
              (focus && _currentIndex == 1) ? const SizedBox.shrink() : child!,
          child: Container(
          decoration: const BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(24),
              topRight: Radius.circular(24),
            ),
          ),
          clipBehavior: Clip.antiAlias,
          child: BottomNavigationBar(
            elevation: 0,
            currentIndex: _currentIndex,
            onTap: (index) {
              setState(() {
                _currentIndex = index;
              });
            },
            type: BottomNavigationBarType.fixed,
            backgroundColor: Theme.of(context).brightness == Brightness.dark 
                ? AppColors.darkSurface 
                : Theme.of(context).colorScheme.primary.withValues(alpha: 0.05),
            selectedItemColor: Theme.of(context).brightness == Brightness.dark
                ? AppColors.darkGoldenAccent 
                : AppColors.lightPrimaryDark, // الزيتي الغامق
            unselectedItemColor: Theme.of(context).brightness == Brightness.dark
                ? Colors.white.withValues(alpha: 0.6)
                : AppColors.lightPrimaryDark.withValues(alpha: 0.5),
            selectedLabelStyle: const TextStyle(fontWeight: FontWeight.bold),
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.home_outlined),
                activeIcon: const Icon(Icons.home),
                label: l10n.navHome,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.menu_book_outlined),
                activeIcon: const Icon(Icons.menu_book),
                label: l10n.navQuran,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.mosque_outlined),
                activeIcon: const Icon(Icons.mosque),
                label: l10n.navAzkar,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.radio_outlined),
                activeIcon: const Icon(Icons.radio),
                label: l10n.navRadio,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.more_horiz_outlined),
                activeIcon: const Icon(Icons.more_horiz),
                label: l10n.navMore,
              ),
            ],
          ),
        )),
      ),
    );
  }
}
