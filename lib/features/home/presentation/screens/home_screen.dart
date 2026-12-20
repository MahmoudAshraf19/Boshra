import '../../../prayer/presentation/widgets/notification_permission_banner.dart';
import 'package:flutter/material.dart';
import '../../../../core/theme/sky_theme.dart';
import '../../../tracker/presentation/widgets/prayer_garden_card.dart';
import '../../../rajab/presentation/rajab_card.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../core/navigation/app_navigator.dart';
import '../../../adhan_scene/data/adhan_i18n.dart';
import '../controllers/home_controller.dart';
import '../widgets/ayah_of_the_day_card.dart';
import '../widgets/daily_wird_card.dart';
import '../widgets/quran_hub_card.dart';
import '../widgets/quick_access_card.dart';
import '../widgets/radio_resume_card.dart';
import '../widgets/daily_fun_card.dart';
import '../widgets/discover_section.dart';
import '../widgets/quran_marks_card.dart';
import '../../../../core/notifications/notification_coordinator.dart';
import '../../../quran/data/repositories/quran_repository.dart';
import '../../../azkar/presentation/screens/azkar_details_screen.dart';
import '../../../azkar/presentation/providers/azkar_provider.dart';
import 'package:provider/provider.dart';
import '../../../quran/presentation/widgets/tafsir_bottom_sheet.dart';
import '../../../quran/presentation/widgets/recitation_bottom_sheet.dart';

class HomeScreen extends StatefulWidget {
  final Function(int)? onTabChange;
  
  const HomeScreen({super.key, this.onTabChange});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeController _controller;

  // Smart ordering (recomputed cheaply on every controller tick, setState only when it flips).
  bool _azkarFirst = false; // within 2h after Fajr / Asr -> Azkar goes above the Quran card
  bool _isFriday = DateTime.now().weekday == DateTime.friday; // Friday -> today's challenges (Friday chest) right after Quick access

  @override
  void initState() {
    super.initState();
    _controller = HomeController();
    _controller.addListener(_refreshOrder);
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      NotificationCoordinator.instance.rescheduleAll();
    });
  }

  @override
  void dispose() {
    _controller.removeListener(_refreshOrder);
    _controller.dispose();
    super.dispose();
  }

  void _refreshOrder() {
    final now = DateTime.now();
    final friday = now.weekday == DateTime.friday;

    var azkarFirst = false;
    final t = _controller.prayerTimes?.timings;
    if (t != null) {
      final nowMin = now.hour * 60 + now.minute;
      bool within2hAfter(String raw) {
        final m = RegExp(r'(\d{1,2}):(\d{2})').firstMatch(raw);
        if (m == null) return false;
        final start = int.parse(m.group(1)!) * 60 + int.parse(m.group(2)!);
        final diff = nowMin - start;
        return diff >= 0 && diff < 120;
      }
      azkarFirst = within2hAfter(t.fajr) || within2hAfter(t.asr);
    }

    if (friday != _isFriday || azkarFirst != _azkarFirst) {
      if (!mounted) return;
      setState(() {
        _isFriday = friday;
        _azkarFirst = azkarFirst;
      });
    }
  }

  void _openAzkar() {
    final hour = DateTime.now().hour;
    final isMorning = hour < 15;
    final arKey = isMorning ? 'أذكار الصباح' : 'أذكار المساء';
    final enKeyword = isMorning ? 'Morning' : 'Evening';

    final provider = context.read<AzkarProvider>();
    String targetKey = arKey;

    if (!provider.groupedAzkar.containsKey(arKey)) {
      try {
        targetKey = provider.groupedAzkar.keys.firstWhere(
          (k) => k.toLowerCase().contains(enKeyword.toLowerCase()) || k.contains(arKey),
        );
      } catch (_) {
        if (provider.groupedAzkar.isNotEmpty) {
          targetKey = provider.groupedAzkar.keys.first;
        }
      }
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => AzkarDetailsScreen(categoryName: targetKey),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final headerTheme = HomeHeaderTheme.of(context);
    
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,
            expandedHeight: MediaQuery.of(context).size.height * 0.55,
            pinned: true,
            elevation: 0,
            stretch: true,
            toolbarHeight: 60.0,
            surfaceTintColor: Colors.transparent,

            flexibleSpace: FlexibleSpaceBar(
              stretchModes: const [StretchMode.zoomBackground],
              titlePadding: const EdgeInsets.only(left: 20, right: 20, bottom: 16),
              title: LayoutBuilder(
                builder: (context, constraints) {
                  // When expanded, we don't show the title.
                  // When collapsed (app bar mode), we show a mini version of the header.
                  final bool isCollapsed = constraints.biggest.height <= kToolbarHeight + 60;
                  if (!isCollapsed) return const SizedBox.shrink();
                  
                  return AnimatedBuilder(
                    animation: _controller,
                    builder: (context, _) {
                      return Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.greeting,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.bold,
                              color: headerTheme.collapsedTitle,
                            ),
                          ),
                          Text(
                            _controller.locationName,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              fontSize: 10,
                              color: headerTheme.collapsedSubtitle,
                            ),
                          ),
                        ],
                      );
                    }
                  );
                },
              ),
              background: Padding(
                padding: const EdgeInsets.only(bottom: 24),
                child: ClipRRect(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(24),
                    bottomRight: Radius.circular(24),
                  ),
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      // Background Image
                      Image.asset(
                        isDark 
                            ? 'assets/images/banner_header_dark.png' 
                            : 'assets/images/banner_header_light.png',
                        fit: BoxFit.cover,
                      ),
                      
                      // Living sky: gradient + sun/moon on the real arc of the day + season (toggle in More)
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (context, _) {
                          final pt = _controller.prayerTimes;
                          if (pt == null) return const SizedBox.shrink();
                          return SkyBackdrop(timings: pt.timings, dark: isDark);
                        },
                      ),

                      // Gradient Overlay for readability
                      DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: headerTheme.scrimColors,
                            stops: const [0.0, 0.5, 1.0],
                          ),
                        ),
                      ),
                      
                      // Content
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (context, _) {
                          final headerMainColor = headerTheme.mainText;
                          final headerSubColor = headerTheme.secondaryText;
                          final headerAccentColor = headerTheme.accent;
                          
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              SafeArea(
                                bottom: false,
                                child: Padding(
                                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Icon(Icons.volunteer_activism, color: headerAccentColor, size: 20),
                                                const SizedBox(width: 8),
                                                Flexible(
                                                  child: Text(
                                                    l10n.greeting,
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      fontSize: 20,
                                                      fontWeight: FontWeight.bold,
                                                      color: headerMainColor,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                            const SizedBox(height: 8),
                                            Row(
                                              children: [
                                                Icon(Icons.location_on_outlined, color: headerSubColor, size: 16),
                                                const SizedBox(width: 4),
                                                Flexible(
                                                  child: Text(
                                                    _controller.locationName,
                                                    maxLines: 1,
                                                    overflow: TextOverflow.ellipsis,
                                                    style: TextStyle(
                                                      fontSize: 14,
                                                      color: headerSubColor,
                                                    ),
                                                  ),
                                                ),
                                              ],
                                            ),
                                              if (_controller.hijriDate != null) ...[
                                                const SizedBox(height: 6),
                                                Row(
                                                  children: [
                                                    Icon(Icons.calendar_today_outlined, color: headerSubColor, size: 14),
                                                    const SizedBox(width: 4),
                                                    Flexible(
                                                      child: Builder(builder: (context) {
                                                        final lang = Localizations.localeOf(context).languageCode;
                                                        final h = _controller.hijriDate!;
                                                        final parts = h.date.split('-');
                                                        final mNum = parts.length >= 2 ? int.tryParse(parts[1]) : null;
                                                        final monthLabel = mNum != null
                                                            ? AppLocaleUtils.hijriMonthName(mNum, lang)
                                                            : (AppLocaleUtils.isRtlCode(lang) ? h.monthAr : h.monthEn);
                                                        final dayLabel = AppLocaleUtils.formatDigits(h.day, lang);
                                                        final yearLabel = AppLocaleUtils.formatDigits(h.year, lang);
                                                        return Text(
                                                          '$dayLabel $monthLabel $yearLabel',
                                                          maxLines: 1,
                                                          overflow: TextOverflow.ellipsis,
                                                          style: TextStyle(
                                                            fontSize: 14,
                                                            color: headerSubColor,
                                                          ),
                                                        );
                                                      }),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              
                              const Spacer(),
                              
                              // Center Dome Area: Next Prayer Info
                              if (_controller.prayerTimes != null) ...[
                                Flexible(
                                  flex: 4,
                                  child: Center(
                                    child: FittedBox(
                                      fit: BoxFit.scaleDown,
                                      child: Padding(
                                        padding: const EdgeInsets.symmetric(horizontal: 16),
                                        child: _controller.inAdhanWindow
                                            ? _adhanWindowBlock(l10n, headerMainColor, headerAccentColor, headerSubColor)
                                            : Column(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              _getLocalizedPrayerName(_controller.nextPrayerName, l10n), 
                                              style: TextStyle(
                                                fontSize: 36,
                                                fontWeight: FontWeight.bold,
                                                color: headerMainColor,
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              _controller.formattedCountdown,
                                              style: TextStyle(
                                                fontSize: 42,
                                                fontWeight: FontWeight.bold,
                                                color: headerAccentColor,
                                                fontFamily: 'Courier',
                                              ),
                                            ),
                                            const SizedBox(height: 4),
                                            Text(
                                              l10n.untilNextPrayer(_getLocalizedPrayerName(_controller.nextPrayerName, l10n)),
                                              style: TextStyle(
                                                fontSize: 14,
                                                color: headerSubColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                
                                const Spacer(),
                                
                                // 5 Prayers Row at the bottom
                                Container(
                                  padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).scaffoldBackgroundColor,
                                    borderRadius: const BorderRadius.only(
                                      topLeft: Radius.circular(32),
                                      topRight: Radius.circular(32),
                                    ),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Expanded(child: _buildPrayerItem(l10n.fajr, _controller.prayerTimes!.timings.fajr, Icons.wb_twilight, _controller.highlightedPrayerName == 'Fajr')),
                                      Expanded(child: _buildPrayerItem(l10n.dhuhr, _controller.prayerTimes!.timings.dhuhr, Icons.wb_sunny_outlined, _controller.highlightedPrayerName == 'Dhuhr')),
                                      Expanded(child: _buildPrayerItem(l10n.asr, _controller.prayerTimes!.timings.asr, Icons.light_mode_outlined, _controller.highlightedPrayerName == 'Asr')),
                                      Expanded(child: _buildPrayerItem(l10n.maghrib, _controller.prayerTimes!.timings.maghrib, Icons.wb_twilight_outlined, _controller.highlightedPrayerName == 'Maghrib')),
                                      Expanded(child: _buildPrayerItem(l10n.isha, _controller.prayerTimes!.timings.isha, Icons.nights_stay_outlined, _controller.highlightedPrayerName == 'Isha')),
                                    ],
                                  ),
                                ),
                              ] else if (_controller.isLoading) ...[
                                const Spacer(),
                                Center(child: CircularProgressIndicator(color: headerMainColor)),
                                const Spacer(),
                              ],
                            ],
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          
          // The rest of the Home Screen Content
          //
          // Order:  permission banner -> prayer garden -> quick access (2x4 grid)
          //         -> [Friday: today's challenges] -> Quran + Azkar (Azkar first for 2h after Fajr/Asr)
          //         -> ayah of the day -> discover -> my Quran marks
          SliverList(
            delegate: SliverChildListDelegate([
              const NotificationPermissionBanner(),
              const SizedBox(height: 12),
              // Prayer garden: one tree per prayer that grows with your streak, tap to mark "prayed"
              AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  final pt = _controller.prayerTimes;
                  if (pt == null) return const SizedBox.shrink();
                  final x = pt.timings;
                  return PrayerGardenCard(times: [x.fajr, x.dhuhr, x.asr, x.maghrib, x.isha]);
                },
              ),

              // Rajab journey card (renders nothing outside Rajab)
              const RajabCard(),

              // Everyday tools
              QuickAccessCard(
                onTabChange: widget.onTabChange,
              ),

              // One-tap "continue listening" to the last radio station (hidden until first use).
              RadioResumeCard(onOpenRadio: () => widget.onTabChange?.call(3)),

              // Friday: surface today's challenges (Friday chest) right under the tools
              if (_isFriday) const DailyFunCard(key: ValueKey('fun_friday')),

              // Quran + Azkar: swap order right after Fajr / Asr
              if (_azkarFirst) ...[
                DailyWirdCard(key: const ValueKey('azkar'), onContinue: _openAzkar),
                const QuranHubCard(key: ValueKey('quran_hub')),
              ] else ...[
                const QuranHubCard(key: ValueKey('quran_hub')),
                DailyWirdCard(key: const ValueKey('azkar'), onContinue: _openAzkar),
              ],

              AnimatedBuilder(
                animation: _controller,
                builder: (context, _) {
                  if (_controller.dailyAyah != null) {
                    return AyahOfTheDayCard(
                      ayah: _controller.dailyAyah!,
                      onListen: () async {
                        final ayah = _controller.dailyAyah!;
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (ctx) => const Center(child: CircularProgressIndicator()),
                        );
                        final surah = await QuranRepository().getSurah(ayah.surahNumber ?? 1, useUthmani: true);
                        if (mounted) Navigator.pop(context); // close loading
                        if (surah != null && mounted) {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) => RecitationBottomSheet(
                              initialAyah: ayah,
                              surah: surah,
                              locale: Localizations.localeOf(context).languageCode,
                            ),
                          );
                        }
                      },
                      onTafseer: () async {
                        final ayah = _controller.dailyAyah!;
                        showDialog(
                          context: context,
                          barrierDismissible: false,
                          builder: (ctx) => const Center(child: CircularProgressIndicator()),
                        );
                        final surah = await QuranRepository().getSurah(ayah.surahNumber ?? 1, useUthmani: true);
                        if (mounted) Navigator.pop(context); // close loading
                        if (surah != null && mounted) {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true,
                            backgroundColor: Colors.transparent,
                            builder: (context) => TafsirBottomSheet(
                              ayah: ayah,
                              surah: surah,
                              locale: Localizations.localeOf(context).languageCode,
                            ),
                          );
                        }
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),

              // Story of the Hijri day, today's challenges, Journey / Campaigns / Ibtada
              DiscoverSection(showDailyFun: !_isFriday),

              const SizedBox(height: 16),
              QuranMarksCard(onTabChange: widget.onTabChange),
              const SizedBox(height: 32), // padding at the bottom
            ]),
          ),
        ],
      ),
    );
  }
  
  String _getLocalizedPrayerName(String englishName, AppLocalizations l10n) {
    switch (englishName.toLowerCase()) {
      case 'fajr':
        return l10n.fajr;
      case 'dhuhr':
        return l10n.dhuhr;
      case 'asr':
        return l10n.asr;
      case 'maghrib':
        return l10n.maghrib;
      case 'isha':
        return l10n.isha;
      default:
        return englishName;
    }
  }

  /// Between the Adhan and the mosque's iqama the dome stays on the CURRENT prayer
  /// ("It's time for the Dhuhr Adhan") with a countdown to the iqama – then it moves on.
  Widget _adhanWindowBlock(AppLocalizations l10n, Color main, Color accent, Color sub) {
    final name = _getLocalizedPrayerName(_controller.currentPrayerName, l10n);
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            _PulseDot(color: accent),
            const SizedBox(width: 10),
            Text(
              AdhanI18n.t(context, 'now_title', {'prayer': name}),
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold, color: main),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Text(
          _controller.formattedIqamaCountdown,
          style: TextStyle(fontSize: 42, fontWeight: FontWeight.bold, color: accent, fontFamily: 'Courier'),
        ),
        const SizedBox(height: 4),
        Text(AdhanI18n.t(context, 'until_iqama'), style: TextStyle(fontSize: 14, color: sub)),
        const SizedBox(height: 10),
        OutlinedButton.icon(
          onPressed: () => AppRoutes.handle('adhan:${_controller.currentPrayerIndex}'),
          icon: const Icon(Icons.mosque, size: 18),
          label: Text(AdhanI18n.t(context, 'scene_btn')),
          style: OutlinedButton.styleFrom(
            foregroundColor: main,
            side: BorderSide(color: accent.withValues(alpha: 0.7)),
            shape: const StadiumBorder(),
          ),
        ),
      ],
    );
  }

  Widget _buildPrayerItem(String name, String timeStr, IconData icon, bool isNext) {
    // Format the time slightly
    String formattedTime = timeStr.split(' ')[0]; // Remove timezone part if any
    final accent = HomeHeaderTheme.of(context).accent;
    
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 10),
      decoration: isNext
          ? BoxDecoration(
              color: accent.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(24),
            )
          : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: isNext ? accent : Theme.of(context).unselectedWidgetColor,
            size: 24,
          ),
          const SizedBox(height: 6),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              name, 
              maxLines: 1,
              style: TextStyle(
                fontSize: 12,
                fontWeight: isNext ? FontWeight.bold : FontWeight.w500,
                color: isNext ? accent : Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ),
          const SizedBox(height: 4),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              formattedTime,
              maxLines: 1,
              style: TextStyle(
                fontSize: 14,
                fontWeight: isNext ? FontWeight.bold : FontWeight.normal,
                color: isNext ? Theme.of(context).textTheme.bodyLarge?.color : Theme.of(context).unselectedWidgetColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}


class _PulseDot extends StatefulWidget {
  final Color color;
  const _PulseDot({required this.color});

  @override
  State<_PulseDot> createState() => _PulseDotState();
}

class _PulseDotState extends State<_PulseDot> with SingleTickerProviderStateMixin {
  late final AnimationController _c =
      AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) => Container(
        width: 12,
        height: 12,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: widget.color,
          boxShadow: [BoxShadow(color: widget.color.withValues(alpha: 0.6 * _c.value), blurRadius: 4 + 10 * _c.value, spreadRadius: 1 + 3 * _c.value)],
        ),
      ),
    );
  }
}
