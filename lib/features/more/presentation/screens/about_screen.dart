import '../../../../core/utils/app_locale_utils.dart';
import 'package:boshra/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

/// Professional, highly visual and localizable "About Boshra" screen.
class AboutScreen extends StatefulWidget {
  const AboutScreen({super.key});

  @override
  State<AboutScreen> createState() => _AboutScreenState();
}

class _AboutScreenState extends State<AboutScreen> {
  static String? _cachedVersion;
  static String? _cachedBuildNumber;

  late String _version = _cachedVersion ?? '1.0.0';
  late String _buildNumber = _cachedBuildNumber ?? '4';

  @override
  void initState() {
    super.initState();
    if (_cachedVersion == null) {
      _loadPackageInfo();
    }
  }

  Future<void> _loadPackageInfo() async {
    try {
      final info = await PackageInfo.fromPlatform();
      _cachedVersion = info.version;
      _cachedBuildNumber = info.buildNumber;
      if (mounted) {
        setState(() {
          _version = info.version;
          _buildNumber = info.buildNumber;
        });
      }
    } catch (_) {}
  }

  Future<void> _launchUrl(String urlString, {LaunchMode mode = LaunchMode.platformDefault}) async {
    final url = Uri.parse(urlString);
    if (await canLaunchUrl(url)) {
      await launchUrl(url, mode: mode);
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF141A14) : cs.surface;
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          l10n.aboutTitle,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 36),
        children: [
          // APP HERO HEADER
          Center(
            child: Column(
              children: [
                SizedBox(
                  width: 96,
                  height: 96,
                  child: Image.asset(
                    'assets/icons/main_logo.png',
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.mosque_rounded,
                      size: 56,
                      color: cs.primary,
                    ),
                  ),
                ),
                const SizedBox(height: 18),
                Text(
                  l10n.appTitle,
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: cs.primary,
                    letterSpacing: AppLocaleUtils.isConnectedScript(
                            Localizations.localeOf(context).languageCode)
                        ? null
                        : 1.1,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.aboutTagline,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.5,
                    color: cs.onSurfaceVariant,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 10),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
                  decoration: BoxDecoration(
                    color: cs.primary.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                    border: Border.all(color: cs.primary.withValues(alpha: 0.2)),
                  ),
                  child: Text(
                    'v$_version (Build $_buildNumber)',
                    style: TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.bold,
                      color: cs.primary,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // VISION & MISSION CARD
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [cs.primary.withValues(alpha: 0.2), cs.surfaceContainerHighest]
                    : [cs.primary.withValues(alpha: 0.08), cs.primaryContainer.withValues(alpha: 0.25)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: cs.primary.withValues(alpha: 0.2)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.auto_awesome_rounded, color: cs.primary, size: 22),
                    const SizedBox(width: 8),
                    Text(
                      l10n.aboutMissionTitle,
                      style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Text(
                  l10n.aboutMissionBody,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.65,
                    color: cs.onSurface,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // CORE FEATURES LIST
          _SectionTitle(
            icon: Icons.stars_rounded,
            title: l10n.aboutCoreFeatures,
          ),
          const SizedBox(height: 12),
          _CardContainer(
            children: [
              _FeatureTile(
                icon: Icons.menu_book_rounded,
                title: l10n.aboutFeatQuranTitle,
                subtitle: l10n.aboutFeatQuranSub,
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.headset_rounded,
                title: l10n.aboutFeatAudioTitle,
                subtitle: l10n.aboutFeatAudioSub,
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.access_time_filled_rounded,
                title: l10n.aboutFeatPrayerTitle,
                subtitle: l10n.aboutFeatPrayerSub,
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.flutter_dash_rounded,
                title: l10n.aboutFeatBirdTitle,
                subtitle: l10n.aboutFeatBirdSub,
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.park_rounded,
                title: l10n.aboutFeatGardenTitle,
                subtitle: l10n.aboutFeatGardenSub,
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.quiz_rounded,
                title: l10n.aboutFeatQuizTitle,
                subtitle: l10n.aboutFeatQuizSub,
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.light_mode_rounded,
                title: l10n.aboutFeatNamesTitle,
                subtitle: l10n.aboutFeatNamesSub,
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.card_giftcard_rounded,
                title: l10n.aboutFeatChestTitle,
                subtitle: l10n.aboutFeatChestSub,
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.fingerprint_rounded,
                title: l10n.aboutFeatTasbihTitle,
                subtitle: l10n.aboutFeatTasbihSub,
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.explore_rounded,
                title: l10n.aboutFeatQiblaTitle,
                subtitle: l10n.aboutFeatQiblaSub,
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.radio_rounded,
                title: l10n.aboutFeatRadioTitle,
                subtitle: l10n.aboutFeatRadioSub,
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.shield_moon_rounded,
                title: l10n.aboutFeatBattlesTitle,
                subtitle: l10n.aboutFeatBattlesSub,
              ),
              const Divider(height: 1),
              _FeatureTile(
                icon: Icons.wb_twilight_rounded,
                title: l10n.aboutFeatThemeTitle,
                subtitle: l10n.aboutFeatThemeSub,
              ),
            ],
          ),

          const SizedBox(height: 28),

          // ACTION CARDS (RATE, SHARE, CONTACT, LICENSES)
          _SectionTitle(
            icon: Icons.favorite_outline_rounded,
            title: l10n.aboutConnectSection,
          ),
          const SizedBox(height: 12),
          _CardContainer(
            children: [
              _ActionTile(
                icon: Icons.star_rate_rounded,
                title: l10n.aboutRateTitle,
                subtitle: l10n.aboutRateSub,
                onTap: () => _launchUrl('https://play.google.com/store/apps/details?id=com.app.boshra', mode: LaunchMode.externalApplication),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.share_rounded,
                title: l10n.aboutShareTitle,
                subtitle: l10n.aboutShareSub,
                onTap: () {
                  Share.share(l10n.aboutShareMessage);
                },
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.chat_rounded,
                title: l10n.aboutWhatsappTitle,
                subtitle: l10n.aboutWhatsappSub,
                onTap: () => _launchUrl('https://wa.me/201150125129', mode: LaunchMode.externalApplication),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.mail_outline_rounded,
                title: l10n.aboutEmailTitle,
                subtitle: 'mahmoudashraf.eng19@gmail.com',
                onTap: () => _launchUrl('mailto:mahmoudashraf.eng19@gmail.com?subject=Boshra%20Feedback'),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.code_rounded,
                title: l10n.aboutLicensesTitle,
                subtitle: l10n.aboutLicensesSub,
                onTap: () {
                  showLicensePage(
                    context: context,
                    applicationName: 'Boshra',
                    applicationVersion: _version,
                    applicationIcon: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Image.asset(
                        'assets/icons/main_logo.png',
                        width: 64,
                        errorBuilder: (c, e, s) => Icon(Icons.mosque_rounded, size: 64, color: cs.primary),
                      ),
                    ),
                    applicationLegalese: l10n.aboutLegalese,
                  );
                },
              ),
            ],
          ),

          const SizedBox(height: 28),

          // DEVELOPER INFO & DEDICATION
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: cs.surfaceContainerLow,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: cs.primary.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.code_rounded, color: cs.primary, size: 24),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            l10n.aboutDevelopedBy,
                            style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            l10n.aboutDeveloperName,
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),

                // MEMORIAL & DEDICATION (SADAQAH JARIYAH)
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: isDark
                        ? cs.primary.withValues(alpha: 0.15)
                        : cs.primaryContainer.withValues(alpha: 0.4),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: cs.primary.withValues(alpha: 0.3), width: 1.2),
                  ),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.favorite_rounded, color: cs.primary, size: 18),
                          const SizedBox(width: 8),
                          Text(
                            l10n.aboutDedicationBadge,
                            style: TextStyle(
                              fontSize: 13.5,
                              fontWeight: FontWeight.bold,
                              color: cs.primary,
                            ),
                          ),
                          const SizedBox(width: 8),
                          Icon(Icons.favorite_rounded, color: cs.primary, size: 18),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text(
                        l10n.aboutDedicationPerson,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15.5,
                          fontWeight: FontWeight.bold,
                          height: 1.5,
                          color: cs.onSurface,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        l10n.aboutDedicationDua,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 13,
                          fontStyle: FontStyle.italic,
                          height: 1.6,
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 14),
                Text(
                  l10n.aboutClosingDua,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    height: 1.6,
                    color: cs.onSurfaceVariant.withValues(alpha: 0.85),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // FOOTER
          Center(
            child: Column(
              children: [
                Text(
                  l10n.aboutVersionLine(_version, _buildNumber),
                  style: TextStyle(
                    color: cs.onSurfaceVariant.withValues(alpha: 0.8),
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  l10n.aboutFooterLove,
                  style: TextStyle(
                    color: cs.onSurfaceVariant.withValues(alpha: 0.6),
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final IconData icon;
  final String title;
  const _SectionTitle({required this.icon, required this.title});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      children: [
        Icon(icon, color: cs.primary, size: 20),
        const SizedBox(width: 8),
        Text(
          title,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: cs.onSurface,
          ),
        ),
      ],
    );
  }
}

class _CardContainer extends StatelessWidget {
  final List<Widget> children;
  const _CardContainer({required this.children});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      decoration: BoxDecoration(
        color: isDark ? cs.surfaceContainerHighest.withValues(alpha: 0.45) : Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.35)),
        boxShadow: isDark
            ? []
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.03),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: children,
      ),
    );
  }
}

class _FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const _FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: cs.primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: cs.primary, size: 22),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12.8,
                    color: cs.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ActionTile extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onTap;

  const _ActionTile({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: cs.primary, size: 24),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14.8,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 12.2,
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 19,
              color: cs.onSurfaceVariant.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
}
