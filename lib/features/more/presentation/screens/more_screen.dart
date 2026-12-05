import 'package:flutter/material.dart';
import '../../../post/presentation/post_settings_tile.dart';
import 'package:flutter/services.dart';
import 'package:boshra/l10n/app_localizations.dart';
import 'storage_screen.dart';
import 'privacy_screen.dart';
import 'about_screen.dart';
import 'terms_screen.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/theme/sky_theme.dart';
import '../../../../core/season/season_service.dart';
import '../../../rajab/presentation/rajab_screen.dart';
import '../../../zakat/presentation/screens/zakat_screen.dart';
import '../../../tasbih/presentation/screens/tasbih_screen.dart';
import '../../../tracker/presentation/screens/weekly_summary_screen.dart';
import '../../../diagnostics/presentation/screens/adhan_diagnostics_screen.dart';
import '../../../sadaqa/presentation/screens/sadaqa_jariya_screen.dart';
import '../../../tracker/presentation/screens/prayer_garden_screen.dart';
import '../../../story/presentation/screens/hijri_story_screen.dart';
import '../../../ghazawat/presentation/screens/ghazawat_screen.dart';
import '../../../prophets/data/prophets_i18n.dart';
import '../../../prophets/presentation/screens/prophets_screen.dart';
import '../../../mawarith/data/mawarith_i18n.dart';
import '../../../mawarith/presentation/screens/mawarith_screen.dart';
import '../../../travel_prayer/data/travel_i18n.dart';
import '../../../travel_prayer/presentation/screens/travel_prayer_screen.dart';
import '../../../muslims_journey/data/journey_i18n.dart';
import '../../../muslims_journey/presentation/screens/muslims_journey_screen.dart';
import '../../../kaaba_history/data/kaaba_i18n.dart';
import '../../../kaaba_history/presentation/screens/kaaba_history_screen.dart';
import '../../../widgets/presentation/screens/widget_settings_screen.dart';
import '../../../widgets/data/widget_strings.dart';
import '../../../letters/presentation/screens/letters_screen.dart';
import '../../../gratitude/presentation/screens/gratitude_screen.dart';
import '../../../astro/presentation/screens/qibla_shadow_screen.dart';
import '../../../astro/presentation/screens/moon_screen.dart';
import '../../../accessibility/presentation/screens/access_alert_screen.dart';
import '../../../tracker/presentation/screens/prayer_tracker_screen.dart';
import '../../../prayer/presentation/screens/prayer_mode_screen.dart';
import 'package:provider/provider.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../../core/providers/theme_provider.dart';
import '../../../prayer/presentation/screens/prayer_settings_screen.dart';
import '../widgets/language_bottom_sheet.dart';
import '../widgets/theme_bottom_sheet.dart';

class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key});

  // ── Section titles that are not in the ARB files yet ──────────────────────
  // (move them to l10n later if you want; kept here so nothing else changes)
  static const _worshipTools = {
    'ar': 'أدوات العبادة',
    'ur': 'عبادت کے اوزار',
    'fa': 'ابزارهای عبادت',
    'fr': 'Outils de dévotion',
    'es': 'Herramientas de culto',
    'it': 'Strumenti di culto',
    'hi': 'इबादत के साधन',
    'en': 'Worship Tools',
  };
  static const _myProgress = {
    'ar': 'متابعتي وتقدّمي',
    'ur': 'میری پیش رفت',
    'fa': 'پیشرفت من',
    'fr': 'Ma progression',
    'es': 'Mi progreso',
    'it': 'I miei progressi',
    'hi': 'मेरी प्रगति',
    'en': 'My Progress',
  };
  static const _exploreLearn = {
    'ar': 'استكشف وتعلّم',
    'ur': 'دریافت اور سیکھیں',
    'fa': 'کاوش و یادگیری',
    'fr': 'Explorer et apprendre',
    'es': 'Explora y aprende',
    'it': 'Esplora e impara',
    'hi': 'जानें और सीखें',
    'en': 'Explore & Learn',
  };
  static const _supportBoshra = {
    'ar': 'ادعم بُشرى',
    'ur': 'بشریٰ کی مدد کریں',
    'fa': 'حمایت از بُشرا',
    'fr': 'Soutenir Boshra',
    'es': 'Apoya Boshra',
    'it': 'Sostieni Boshra',
    'hi': 'बुशरा का समर्थन करें',
    'en': 'Support Boshra',
  };

  static String _pick(Map<String, String> m, String lang) => m[lang] ?? m['en']!;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    // Get current language from provider efficiently with select
    final currentLangCode = context.select<LocaleProvider, String>((p) => p.locale.languageCode);
    final currentLangName = LanguageBottomSheet.supportedLanguages.firstWhere(
      (lang) => lang['code'] == currentLangCode,
      orElse: () => {'name': 'English'},
    )['name']!;

    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    String t(String ar, String en) => isAr ? ar : en;

    // Use the same background as Azkar and Quran screens
    final backgroundColor = isDark ? const Color(0xFF1C221A) : Theme.of(context).scaffoldBackgroundColor;

    void open(Widget screen) {
      Navigator.push(context, MaterialPageRoute(builder: (_) => screen));
    }

    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          l10n.moreScreenTitle,
          style: TextStyle(
            color: colorScheme.onSurface,
            fontWeight: FontWeight.bold,
            fontSize: 24,
          ),
        ),
      ),
      body: ListView(
        cacheExtent: 800,
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        padding: const EdgeInsets.all(20.0),
        children: [
          // ───────────────────────────────────────────────────────────────
          // 1) General: look, language, storage
          // ───────────────────────────────────────────────────────────────
          _Section(
            title: l10n.generalSettings,
            children: [
              _SettingsTile(
                iconData: Icons.palette_outlined,
                title: l10n.appearance,
                subtitle: _getThemeSubtitle(context, l10n),
                onTap: () => ThemeBottomSheet.show(context),
              ),
              _SettingsTile(
                iconData: Icons.wb_twilight_outlined,
                title: t('المظهر الحي', 'Living theme'),
                subtitle: t(
                  'خلفية تتغيّر مع الشمس الحقيقية في مدينتك والفصل',
                  'A sky that follows the real sun in your city and the season',
                ),
                onTap: () => _showLivingThemeSheet(context, isAr),
              ),
              _SettingsTile(
                iconData: Icons.nightlight_round,
                title: t('أجواء الشهر', 'Month of the moment'),
                subtitle: t(
                  'مظهر ورحلة خاصة بشهر رجب: عدّاد رمضان وشجرة الموسم والأيام البيض',
                  'A Rajab look and journey: Ramadan countdown, season tree and White Days',
                ),
                onTap: () => _showSeasonSheet(context, isAr),
              ),
              _SettingsTile(
                iconData: Icons.language_outlined,
                title: l10n.appLanguage,
                subtitle: currentLangName,
                onTap: () => LanguageBottomSheet.show(context),
              ),
              _SettingsTile(
                iconData: Icons.folder_open_outlined,
                title: l10n.storage,
                subtitle: l10n.storageDesc,
                onTap: () => open(const StorageScreen()),
              ),
            ],
          ),

          // ───────────────────────────────────────────────────────────────
          // 2) Prayer & alerts: everything that makes the Adhan reach you
          // ───────────────────────────────────────────────────────────────
          _Section(
            title: l10n.alertsSettings,
            children: [
              _SettingsTile(
                iconData: Icons.notifications_none_outlined,
                title: l10n.notifications,
                subtitle: l10n.adhanAndReminders,
                onTap: () => open(const PrayerSettingsScreen()),
              ),
              // Bushra's Post: receive letters from fellow Muslims (on/off)
              const PostReceiveTile(),
              _SettingsTile(
                iconData: Icons.do_not_disturb_on_outlined,
                title: l10n.prayerModeIqamaTitle,
                subtitle: l10n.prayerModeIqamaSub,
                onTap: () => open(const PrayerModeScreen()),
              ),
              _SettingsTile(
                iconData: Icons.vibration_rounded,
                title: l10n.vibrationLightAlertsTitle,
                subtitle: l10n.vibrationLightAlertsSub,
                onTap: () => open(const AccessAlertScreen()),
              ),
              _SettingsTile(
                iconData: Icons.widgets_outlined,
                title: WidgetStrings.of(currentLangCode)['title']!,
                subtitle: WidgetStrings.of(currentLangCode)['subtitle'],
                onTap: () => open(const WidgetSettingsScreen()),
              ),
              _SettingsTile(
                iconData: Icons.health_and_safety_outlined,
                title: l10n.willAdhanRingTitle,
                subtitle: l10n.willAdhanRingSub,
                onTap: () => open(const AdhanDiagnosticsScreen()),
              ),
            ],
          ),

          // ───────────────────────────────────────────────────────────────
          // 3) Worship tools: things you use
          // ───────────────────────────────────────────────────────────────
          _Section(
            title: _pick(_worshipTools, currentLangCode),
            children: [
              _SettingsTile(
                iconData: Icons.flight_takeoff_rounded,
                title: TravelI18n.t(context, 'menu_title'),
                subtitle: TravelI18n.t(context, 'menu_sub'),
                onTap: () => open(const TravelPrayerScreen()),
              ),
              _SettingsTile(
                iconData: Icons.blur_circular_rounded,
                title: l10n.smartTasbihTitle,
                subtitle: l10n.smartTasbihSub,
                onTap: () => open(const TasbihScreen()),
              ),
              _SettingsTile(
                iconData: Icons.calculate_outlined,
                title: l10n.zakatCalcTitle,
                subtitle: l10n.zakatCalcSub,
                onTap: () => open(const ZakatScreen()),
              ),
              _SettingsTile(
                iconData: Icons.balance_rounded,
                title: MawarithI18n.t(context, 'menu_title'),
                subtitle: MawarithI18n.t(context, 'menu_sub'),
                onTap: () => open(const MawarithScreen()),
              ),
            ],
          ),

          // ───────────────────────────────────────────────────────────────
          // 4) My progress: personal tracking & reflection
          // ───────────────────────────────────────────────────────────────
          _Section(
            title: _pick(_myProgress, currentLangCode),
            children: [
              _SettingsTile(
                iconData: Icons.park_outlined,
                title: l10n.prayerTrackerTitle,
                subtitle: l10n.prayerTrackerSub,
                onTap: () => open(const PrayerTrackerScreen()),
              ),
              _SettingsTile(
                iconData: Icons.yard_outlined,
                title: l10n.myGardenTitle,
                subtitle: l10n.myGardenSub,
                onTap: () => open(const PrayerGardenScreen()),
              ),
              _SettingsTile(
                iconData: Icons.insights_outlined,
                title: l10n.weeklySummaryTitle,
                subtitle: l10n.weeklySummarySub,
                onTap: () => open(const WeeklySummaryScreen()),
              ),
              _SettingsTile(
                iconData: Icons.favorite_border_rounded,
                title: l10n.shukranLillahTitle,
                subtitle: l10n.shukranLillahSub,
                onTap: () => open(const GratitudeScreen()),
              ),
              _SettingsTile(
                iconData: Icons.mail_outline_rounded,
                title: l10n.letterToMyselfTitle,
                subtitle: l10n.letterToMyselfSub,
                onTap: () => open(const LettersScreen()),
              ),
            ],
          ),

          // ───────────────────────────────────────────────────────────────
          // 5) Explore & learn: history, stories, astronomy
          // ───────────────────────────────────────────────────────────────
          _Section(
            title: _pick(_exploreLearn, currentLangCode),
            children: [
              _SettingsTile(
                iconData: Icons.auto_stories_outlined,
                title: l10n.hijriDayStoryTitle,
                subtitle: l10n.hijriDayStorySub,
                onTap: () => open(const HijriStoryScreen()),
              ),
              _SettingsTile(
                iconData: Icons.timeline_rounded,
                title: JourneyI18n.t(context, 'menu_title'),
                subtitle: JourneyI18n.t(context, 'menu_sub'),
                onTap: () => open(const MuslimsJourneyScreen()),
              ),
              _SettingsTile(
                iconData: Icons.mosque_rounded,
                title: KaabaI18n.t(context, 'menu_title'),
                subtitle: KaabaI18n.t(context, 'menu_sub'),
                onTap: () => open(const KaabaHistoryScreen()),
              ),
              _SettingsTile(
                iconData: Icons.military_tech_outlined,
                title: l10n.campaignsBetaTitle,
                subtitle: l10n.campaignsBetaSub,
                onTap: () => open(const GhazawatScreen()),
              ),
              _SettingsTile(
                iconData: Icons.menu_book_rounded,
                title: PL.ui(context, 'menu_title'),
                subtitle: PL.ui(context, 'menu_sub'),
                onTap: () => open(const ProphetsScreen()),
              ),
              _SettingsTile(
                iconData: Icons.terrain_rounded,
                title: l10n.hijrahRoadBetaTitle,
                subtitle: l10n.hijrahRoadBetaSub,
                onTap: () => _HijraComingSoonSheet.show(context),
              ),
              _SettingsTile(
                iconData: Icons.dark_mode_outlined,
                title: l10n.theMoonTitle,
                subtitle: l10n.theMoonSub,
                onTap: () => open(const MoonScreen()),
              ),
              _SettingsTile(
                iconData: Icons.wb_sunny_outlined,
                title: l10n.qiblaShadowTitle,
                subtitle: l10n.qiblaShadowSub,
                onTap: () => open(const QiblaShadowScreen()),
              ),
            ],
          ),

          // ───────────────────────────────────────────────────────────────
          // 6) Support Boshra: spread, rate, share
          // ───────────────────────────────────────────────────────────────
          _Section(
            title: _pick(_supportBoshra, currentLangCode),
            children: [
              _SettingsTile(
                iconData: Icons.volunteer_activism_outlined,
                title: l10n.ongoingCharityTitle,
                subtitle: l10n.ongoingCharitySub,
                onTap: () => open(const SadaqaJariyaScreen()),
              ),
              _SettingsTile(
                iconData: Icons.share_outlined,
                title: l10n.shareBoshra,
                subtitle: l10n.shareBoshraDesc,
                onTap: () async {
                  final code = await SadaqaJariyaScreen.inviteCode();
                  await Share.share(SadaqaJariyaScreen.message(code, isAr));
                },
              ),
              _SettingsTile(
                iconData: Icons.star_rate_outlined,
                title: l10n.rateBoshra,
                subtitle: l10n.rateBoshraDesc,
                onTap: () => launchUrl(
                  Uri.parse('https://play.google.com/store/apps/details?id=com.app.boshra'),
                  mode: LaunchMode.externalApplication,
                ),
              ),
            ],
          ),

          // ───────────────────────────────────────────────────────────────
          // 7) Info & support: contact, legal, about
          // ───────────────────────────────────────────────────────────────
          _Section(
            title: l10n.infoAndSupport,
            isLastSection: true,
            children: [
              _SettingsTile(
                iconData: Icons.chat_outlined,
                title: l10n.contactUs,
                subtitle: l10n.contactUsDesc,
                onTap: () => launchUrl(
                  Uri.parse('https://wa.me/201150125129'),
                  mode: LaunchMode.externalApplication,
                ),
              ),
              _SettingsTile(
                iconData: Icons.language_rounded,
                title: l10n.visitWebsite,
                subtitle: l10n.visitWebsiteDesc,
                onTap: () => launchUrl(
                  Uri.parse('https://boshra.web.app/ar'),
                  mode: LaunchMode.externalApplication,
                ),
              ),
              _SettingsTile(
                iconData: Icons.description_outlined,
                title: l10n.termsAndConditions,
                onTap: () => open(const TermsScreen()),
              ),
              _SettingsTile(
                iconData: Icons.shield_outlined,
                title: l10n.privacyAndPermissions,
                onTap: () => open(const PrivacyScreen()),
              ),
              _SettingsTile(
                iconData: Icons.info_outline,
                title: l10n.aboutBoshra,
                onTap: () => open(const AboutScreen()),
              ),
            ],
          ),

          const SizedBox(height: 24), // Bottom padding
        ],
      ),
    );
  }


  static void _showSeasonSheet(BuildContext context, bool ar) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => Consumer<SeasonProvider>(
        builder: (ctx, season, __) => SafeArea(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              SwitchListTile(
                secondary: const Icon(Icons.nightlight_round),
                title: Text(AppLocalizations.of(ctx)!.seasonThemeTitle),
                subtitle: Text(AppLocalizations.of(ctx)!.seasonThemeSub),
                value: season.enabled,
                onChanged: (v) => season.setEnabled(v),
              ),
              if (season.info.isRajab && season.enabled)
                ListTile(
                  leading: const Icon(Icons.park_rounded),
                  title: Text(AppLocalizations.of(ctx)!.openRajabJourney),
                  onTap: () {
                    Navigator.pop(ctx);
                    Navigator.push(context, MaterialPageRoute(builder: (_) => const RajabScreen()));
                  },
                ),
              if (season.active)
                ListTile(
                  leading: const Icon(Icons.replay_rounded),
                  title: Text(AppLocalizations.of(ctx)!.replayRajabIntro),
                  onTap: () {
                    Navigator.pop(ctx);
                    season.replayIntro();
                  },
                ),
              if (SeasonConfig.alwaysOn)
                ListTile(
                  leading: const Icon(Icons.science_outlined),
                  title: Text(ar ? 'وضع المعاينة مفعّل' : 'Design-review mode is ON'),
                  subtitle: Text(ar
                      ? 'رجب ظاهر الآن للمراجعة (اليوم ${SeasonConfig.previewDay}). اجعل SeasonConfig.alwaysOn = false قبل النشر.'
                      : 'Rajab is forced on for review (day ${SeasonConfig.previewDay}). Set SeasonConfig.alwaysOn = false before release.'),
                ),
            ],
          ),
        ),
      ),
    );
  }

  static void _showLivingThemeSheet(BuildContext context, bool ar) {
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => ValueListenableBuilder<bool>(
        valueListenable: SkyTheme.enabled,
        builder: (ctx, on, __) => SafeArea(
          child: SwitchListTile(
            secondary: const Icon(Icons.wb_twilight_rounded),
            title: Text(AppLocalizations.of(ctx)!.livingThemeTitle),
            subtitle: Text(AppLocalizations.of(ctx)!.livingThemeSub),
            value: on,
            onChanged: (v) => SkyTheme.setEnabled(v),
          ),
        ),
      ),
    );
  }

  String _getThemeSubtitle(BuildContext context, AppLocalizations l10n) {
    final mode = context.select<ThemeProvider, ThemeMode>((p) => p.themeMode);
    switch (mode) {
      case ThemeMode.light:
        return l10n.themeLight;
      case ThemeMode.dark:
        return l10n.themeDark;
      case ThemeMode.system:
        return l10n.themeSystem;
    }
  }
}

/// Title + rounded group card + spacing below. Dividers between tiles are
/// added automatically, so no more manual `isLast` flags.
class _Section extends StatelessWidget {
  final String title;
  final List<Widget> children;
  final bool isLastSection;

  const _Section({
    required this.title,
    required this.children,
    this.isLastSection = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _SectionTitle(title: title),
        RepaintBoundary(child: _SettingsGroupCard(children: children)),
        if (!isLastSection) const SizedBox(height: 24),
      ],
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  // Scripts where letter-spacing would break the connected letters.
  static const _noSpacing = {'ar', 'ur', 'fa', 'hi'};

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final lang = Localizations.localeOf(context).languageCode;
    final latin = !_noSpacing.contains(lang);
    return Padding(
      padding: const EdgeInsets.only(left: 16, right: 16, bottom: 8),
      child: Text(
        latin ? title.toUpperCase() : title,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: colorScheme.onSurfaceVariant,
          letterSpacing: latin ? 1.2 : 0,
        ),
      ),
    );
  }
}

class _SettingsGroupCard extends StatelessWidget {
  final List<Widget> children;

  const _SettingsGroupCard({required this.children});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    // Card background color should stand out slightly from scaffold
    final cardColor = isDark ? colorScheme.surfaceContainerHighest.withValues(alpha: 0.5) : Colors.white;
    final dividerColor = isDark ? colorScheme.outlineVariant : Colors.black.withValues(alpha: 0.05);

    return Material(
      color: cardColor,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: BorderSide(
          color: isDark ? colorScheme.outlineVariant : Colors.transparent,
        ),
      ),
      child: Column(
        children: [
          for (var i = 0; i < children.length; i++) ...[
            children[i],
            if (i != children.length - 1)
              Divider(
                height: 1,
                indent: 72, // Aligns with text
                color: dividerColor,
              ),
          ],
        ],
      ),
    );
  }
}

class _SettingsTile extends StatelessWidget {
  final IconData iconData;
  final String title;
  final String? subtitle;
  final VoidCallback onTap;

  const _SettingsTile({
    required this.iconData,
    required this.title,
    this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 14.0),
        child: Row(
          children: [
            // Icon with subtle background
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isDark ? colorScheme.primaryContainer : colorScheme.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(
                iconData,
                color: isDark ? colorScheme.onPrimaryContainer : colorScheme.primary,
                size: 20,
              ),
            ),
            const SizedBox(width: 16),
            // Title and Subtitle
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: colorScheme.onSurface,
                    ),
                  ),
                  if (subtitle != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      subtitle!,
                      style: TextStyle(
                        fontSize: 13,
                        color: colorScheme.onSurfaceVariant,
                      ),
                    ),
                  ],
                ],
              ),
            ),
            // Trailing Chevron (auto-mirrors for RTL via matchTextDirection)
            Icon(
              Icons.chevron_right_rounded,
              size: 20,
              color: colorScheme.onSurfaceVariant.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
}

class _HijraComingSoonSheet extends StatelessWidget {
  const _HijraComingSoonSheet();

  static void show(BuildContext context) {
    HapticFeedback.lightImpact();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (_) => const _HijraComingSoonSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lang = Localizations.localeOf(context).languageCode;
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final data = switch (lang) {
      'ar' => const (
          title: 'على درب الهجرة',
          headline: 'انتظرونا في التحديث القادم إن شاء الله',
          desc: 'نعمل حالياً على تجهيز هذه التجربة التاريخية التفاعلية لتقديمها لكم بأعلى جودة وتأثير واقعي.',
          button: 'حسناً، بانتظاركم',
        ),
      'ur' => const (
          title: 'راہِ ہجرت پر',
          headline: 'اگلی اپ ڈیٹ میں انتظار فرمائیں، ان شاء اللہ',
          desc: 'ہم اس تاریخی تجربے کو بہترین انداز میں پیش کرنے کے لیے تیار کر رہے ہیں، جلد دستیاب ہوگا۔',
          button: 'ٹھیک ہے',
        ),
      'fa' => const (
          title: 'در مسیر هجرت',
          headline: 'در به‌روزرسانی بعدی منتظر باشید، ان‌شاءالله',
          desc: 'در حال آماده‌سازی این تجربه تعاملی و تاریخی با بالاترین کیفیت هستیم و به زودی منتشر خواهد شد.',
          button: 'متوجه شدم',
        ),
      'fr' => const (
          title: 'Sur le chemin de l’Hégire',
          headline: 'Bientôt dans la prochaine mise à jour, Incha Allah',
          desc: 'Nous préparons cette expérience historique et interactive avec la plus grande qualité.',
          button: 'Compris',
        ),
      'es' => const (
          title: 'En el camino de la Hégira',
          headline: 'Espéralo en la próxima actualización, Insha\'Allah',
          desc: 'Estamos preparando esta experiencia histórica interactiva para brindarte la mejor calidad.',
          button: 'Entendido',
        ),
      'it' => const (
          title: 'Sulla via dell’Egira',
          headline: 'In arrivo nel prossimo aggiornamento, Insha\'Allah',
          desc: 'Stiamo preparando questa esperienza storica interattiva per offrirvela con la massima cura.',
          button: 'Ho capito',
        ),
      'hi' => const (
          title: 'हिजरत की राह पर',
          headline: 'अगले अपडेट में इंतज़ार करें, इंशाअल्लाह',
          desc: 'हम इस ऐतिहासिक इंटरैक्टिव अनुभव को बेहतरीन गुणवत्ता के साथ तैयार कर रहे हैं।',
          button: 'ठीक है',
        ),
      _ => const (
          title: 'On the Road of the Hijrah',
          headline: 'Stay tuned in the next update, Insha\'Allah',
          desc: 'We are currently preparing this interactive historical experience to bring it to you with the highest quality.',
          button: 'Got it',
        ),
    };

    return Container(
      decoration: BoxDecoration(
        color: isDark ? cs.surface : Colors.white,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(32)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.12),
            blurRadius: 20,
            offset: const Offset(0, -6),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 20.0),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Handle indicator
              Container(
                width: 44,
                height: 5,
                decoration: BoxDecoration(
                  color: cs.onSurfaceVariant.withValues(alpha: 0.25),
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              const SizedBox(height: 24),

              // Animated icon container
              Container(
                width: 72,
                height: 72,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark
                      ? cs.primaryContainer.withValues(alpha: 0.35)
                      : cs.primary.withValues(alpha: 0.1),
                ),
                child: Icon(
                  Icons.terrain_rounded,
                  size: 36,
                  color: cs.primary,
                ),
              ),
              const SizedBox(height: 18),

              // Feature title badge
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 5),
                decoration: BoxDecoration(
                  color: cs.surfaceContainerHighest.withValues(alpha: isDark ? 0.4 : 0.6),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  data.title,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
              const SizedBox(height: 14),

              // Headline: "انتظرونا في التحديث القادم إن شاء الله"
              Text(
                data.headline,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  height: 1.35,
                  color: cs.onSurface,
                ),
              ),
              const SizedBox(height: 10),

              // Description
              Text(
                data.desc,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: cs.onSurfaceVariant,
                ),
              ),
              const SizedBox(height: 28),

              // Confirm button
              SizedBox(
                width: double.infinity,
                height: 50,
                child: FilledButton(
                  onPressed: () => Navigator.pop(context),
                  style: FilledButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    data.button,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
            ],
          ),
        ),
      ),
    );
  }
}
