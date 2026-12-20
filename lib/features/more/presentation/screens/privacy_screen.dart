import '../../../post/data/post_store.dart';
import '../../../post/data/post_strings.dart';
import '../../../post/presentation/post_screen.dart';
import 'package:flutter/material.dart';
import 'package:app_settings/app_settings.dart';
import 'package:boshra/l10n/app_localizations.dart';
import 'terms_screen.dart';

/// Professional, localizable Privacy & Permissions screen for Boshra.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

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
          l10n.privacyAndPermissions,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
        children: [
          // HEADER HERO CARD
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [cs.primary.withValues(alpha: 0.25), cs.surfaceContainerHighest]
                    : [cs.primary.withValues(alpha: 0.12), cs.primaryContainer.withValues(alpha: 0.35)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: cs.primary.withValues(alpha: 0.25), width: 1.5),
            ),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: cs.primary.withValues(alpha: 0.15),
                  ),
                  child: Icon(Icons.verified_user_rounded, color: cs.primary, size: 44),
                ),
                const SizedBox(height: 14),
                Text(
                  l10n.privacyHeroTitle,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: cs.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.privacyHeroBody,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: cs.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    _TrustBadge(icon: Icons.no_accounts_rounded, text: l10n.privacyBadgeNoAccount),
                    _TrustBadge(icon: Icons.phonelink_lock_rounded, text: l10n.privacyBadgeLocalDefault),
                    _TrustBadge(icon: Icons.block_rounded, text: l10n.privacyBadgeZeroAds),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // SECTION 1: PERMISSIONS & WHY WE NEED THEM
          _SectionHeader(
            icon: Icons.security_rounded,
            title: l10n.privacyPermsSectionTitle,
            subtitle: l10n.privacyPermsSectionSub,
          ),
          const SizedBox(height: 12),
          _CardContainer(
            children: [
              _PermissionItem(
                icon: Icons.location_on_rounded,
                iconColor: const Color(0xFF2E7D32),
                title: l10n.privacyPermLocationTitle,
                reason: l10n.privacyPermLocationReason,
                statusText: l10n.privacyPermLocationStatus,
              ),
              const Divider(height: 1),
              _PermissionItem(
                icon: Icons.notifications_active_rounded,
                iconColor: const Color(0xFF1976D2),
                title: l10n.privacyPermNotifTitle,
                reason: l10n.privacyPermNotifReason,
                statusText: l10n.privacyPermNotifStatus,
              ),
              const Divider(height: 1),
              _PermissionItem(
                icon: Icons.alarm_on_rounded,
                iconColor: const Color(0xFFE65100),
                title: l10n.privacyPermAlarmTitle,
                reason: l10n.privacyPermAlarmReason,
                statusText: l10n.privacyPermAlarmStatus,
              ),
              const Divider(height: 1),
              _PermissionItem(
                icon: Icons.download_for_offline_rounded,
                iconColor: const Color(0xFF6A1B9A),
                title: l10n.privacyPermStorageTitle,
                reason: l10n.privacyPermStorageReason,
                statusText: l10n.privacyPermStorageStatus,
              ),
              const Divider(height: 1),
              _PermissionItem(
                icon: Icons.mic_rounded,
                iconColor: const Color(0xFFD81B60),
                title: l10n.privacyPermMicTitle,
                reason: l10n.privacyPermMicReason,
                statusText: l10n.privacyPermMicStatus,
              ),
              const Divider(height: 1),
              _PermissionItem(
                icon: Icons.battery_charging_full_rounded,
                iconColor: const Color(0xFF00897B),
                title: l10n.privacyPermBatteryTitle,
                reason: l10n.privacyPermBatteryReason,
                statusText: l10n.privacyPermBatteryStatus,
              ),
            ],
          ),

          const SizedBox(height: 28),

          // SECTION 2: DATA GUARANTEES
          _SectionHeader(
            icon: Icons.lock_outline_rounded,
            title: l10n.privacyGuaranteesTitle,
            subtitle: l10n.privacyGuaranteesSub,
          ),
          const SizedBox(height: 12),
          _CardContainer(
            padding: const EdgeInsets.all(18),
            children: [
              _GuaranteeRow(
                icon: Icons.cloud_off_rounded,
                title: l10n.privacyGuarLocalTitle,
                desc: l10n.privacyGuarLocalDesc,
              ),
              const SizedBox(height: 16),
              _GuaranteeRow(
                icon: Icons.money_off_csred_rounded,
                title: l10n.privacyGuarNoAdsTitle,
                desc: l10n.privacyGuarNoAdsDesc,
              ),
              const SizedBox(height: 16),
              _GuaranteeRow(
                icon: Icons.radio_button_checked_rounded,
                title: l10n.privacyGuarRadioTitle,
                desc: l10n.privacyGuarRadioDesc,
              ),
              const SizedBox(height: 16),
              _GuaranteeRow(
                icon: Icons.hub_outlined,
                title: l10n.privacyGuarExternalTitle,
                desc: l10n.privacyGuarExternalDesc,
              ),
            ],
          ),

          const SizedBox(height: 28),

          // BOSHRA'S POST (optional – the only feature that talks to a server)
          AnimatedBuilder(
            animation: PostStore.instance,
            builder: (context, _) {
              final ps = PostStrings.of(context);
              final store = PostStore.instance;
              final birdName = store.birdName;
              final active = store.consent;
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: _SectionHeader(
                          icon: Icons.mail_rounded,
                          title: ps.t('pv_title', name: birdName),
                          subtitle: ps.t('on_p3'),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                        decoration: BoxDecoration(
                          color: (active ? Colors.green : cs.onSurfaceVariant).withValues(alpha: 0.14),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          active ? l10n.privacyStatusActive : l10n.privacyStatusOff,
                          style: TextStyle(
                            fontSize: 11.5,
                            fontWeight: FontWeight.bold,
                            color: active ? Colors.green.shade700 : cs.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _CardContainer(
                    padding: const EdgeInsets.all(18),
                    children: [
                      _GuaranteeRow(
                        icon: Icons.power_settings_new_rounded,
                        title: l10n.privacyZeroServerTitle,
                        desc: l10n.privacyZeroServerDesc,
                      ),
                      const SizedBox(height: 16),
                      _GuaranteeRow(icon: Icons.cloud_upload_rounded, title: ps.t('pv_t1'), desc: ps.t('pv_p1')),
                      const SizedBox(height: 16),
                      _GuaranteeRow(icon: Icons.visibility_off_rounded, title: ps.t('pv_t2'), desc: ps.t('pv_p2')),
                      const SizedBox(height: 16),
                      _GuaranteeRow(icon: Icons.gavel_rounded, title: ps.t('pv_t3'), desc: ps.t('pv_p3')),
                      const SizedBox(height: 16),
                      _GuaranteeRow(icon: Icons.tune_rounded, title: ps.t('pv_t4'), desc: ps.t('pv_p4')),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.tonalIcon(
                          onPressed: () => showPostSettings(context),
                          icon: const Icon(Icons.tune_rounded, size: 18),
                          label: Text(ps.t('pv_open', name: birdName)),
                        ),
                      ),
                    ],
                  ),
                ],
              );
            },
          ),

          const SizedBox(height: 28),

          // SECTION 3: MANAGEMENT ACTIONS
          _SectionHeader(
            icon: Icons.tune_rounded,
            title: l10n.privacyManageTitle,
          ),
          const SizedBox(height: 12),
          _CardContainer(
            children: [
              _ActionTile(
                icon: Icons.settings_applications_rounded,
                title: l10n.privacyOpenAppPermsTitle,
                subtitle: l10n.privacyOpenAppPermsSub,
                onTap: () => AppSettings.openAppSettings(),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.notifications_paused_rounded,
                title: l10n.privacySystemNotifTitle,
                subtitle: l10n.privacySystemNotifSub,
                onTap: () => AppSettings.openAppSettings(type: AppSettingsType.notification),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.menu_book_rounded,
                title: l10n.privacyReadTermsTitle,
                subtitle: l10n.privacyReadTermsSub,
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TermsScreen())),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // BOTTOM NOTE
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cs.primaryContainer.withValues(alpha: 0.35),
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: cs.primary.withValues(alpha: 0.2)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(Icons.favorite_rounded, color: cs.primary, size: 24),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    l10n.privacyFooterNote,
                    style: TextStyle(
                      fontSize: 13.5,
                      height: 1.5,
                      color: cs.onSurface,
                    ),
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

class _TrustBadge extends StatelessWidget {
  final IconData icon;
  final String text;
  const _TrustBadge({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: cs.surface.withValues(alpha: 0.8),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16, color: cs.primary),
          const SizedBox(width: 6),
          Text(text, style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: cs.onSurface)),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final IconData icon;
  final String title;
  final String? subtitle;
  const _SectionHeader({required this.icon, required this.title, this.subtitle});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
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
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 4),
          Text(
            subtitle!,
            style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant),
          ),
        ],
      ],
    );
  }
}

class _CardContainer extends StatelessWidget {
  final List<Widget> children;
  final EdgeInsetsGeometry? padding;
  const _CardContainer({required this.children, this.padding});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: isDark ? cs.surfaceContainerHighest.withValues(alpha: 0.45) : Colors.white,
        borderRadius: BorderRadius.circular(20),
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

class _PermissionItem extends StatelessWidget {
  final IconData icon;
  final Color iconColor;
  final String title;
  final String reason;
  final String statusText;

  const _PermissionItem({
    required this.icon,
    required this.iconColor,
    required this.title,
    required this.reason,
    required this.statusText,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: iconColor.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Icon(icon, color: iconColor, size: 24),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                      decoration: BoxDecoration(
                        color: iconColor.withValues(alpha: 0.1),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        statusText,
                        style: TextStyle(color: iconColor, fontSize: 11, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 6),
                Text(
                  reason,
                  style: TextStyle(fontSize: 13, height: 1.45, color: cs.onSurfaceVariant),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GuaranteeRow extends StatelessWidget {
  final IconData icon;
  final String title;
  final String desc;
  const _GuaranteeRow({required this.icon, required this.title, required this.desc});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: cs.primary.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, color: cs.primary, size: 20),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 14.5, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(desc, style: TextStyle(fontSize: 12.5, height: 1.45, color: cs.onSurfaceVariant)),
            ],
          ),
        ),
      ],
    );
  }
}

class _ActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _ActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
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
                  Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant)),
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
