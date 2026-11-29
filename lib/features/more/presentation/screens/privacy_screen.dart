import '../../../post/data/post_store.dart';
import '../../../post/data/post_strings.dart';
import '../../../post/presentation/post_screen.dart';
import 'package:flutter/material.dart';
import 'package:app_settings/app_settings.dart';
import 'package:boshra/features/quran/data/quran_i18n.dart';
import 'terms_screen.dart';

/// Professional, localizable Privacy & Permissions screen for Boshra.
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF141A14) : cs.surface;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.qt('الخصوصية والصلاحيات', 'Privacy & Permissions'),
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
                  context.qt('أمانك وخصوصيتك أمانة ومسؤولية', 'Your Privacy Is Our Sacred Trust'),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: cs.onSurface,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  context.qt(
                    'تطبيق بُشرى مجاني بالكامل لوجه الله تعالى، صُمّم بلا إعلانات، وبلا تتبع، وبلا جمع لبياناتك الشخصية. كل ما تقوم به يبقى على جهازك فقط، باستثناء ميزة «بريد بُشرى» الاختيارية إن فعّلتها.',
                    'Boshra is 100% free for the sake of Allah, designed with zero ads, zero tracking, and no collection of personal data. Everything you do stays solely on your device, except the optional Boshra\'s Post if you turn it on.',
                  ),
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
                    _TrustBadge(icon: Icons.no_accounts_rounded, text: context.qt('بدون حسابات', 'No Account')),
                    _TrustBadge(icon: Icons.phonelink_lock_rounded, text: context.qt('محلي افتراضيًا', 'Local by Default')),
                    _TrustBadge(icon: Icons.block_rounded, text: context.qt('بدون إعلانات', 'Zero Ads')),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 28),

          // SECTION 1: PERMISSIONS & WHY WE NEED THEM
          _SectionHeader(
            icon: Icons.security_rounded,
            title: context.qt('الصلاحيات المطلوبة وسبب استخدامها', 'Permissions & Why They Are Needed'),
            subtitle: context.qt(
              'نطلب فقط الصلاحيات الضرورية لتشغيل الخصائص الدينية بدقة:',
              'We only request permissions essential for accurate religious features:',
            ),
          ),
          const SizedBox(height: 12),
          _CardContainer(
            children: [
              _PermissionItem(
                icon: Icons.location_on_rounded,
                iconColor: const Color(0xFF2E7D32),
                title: context.qt('الموقع الجغرافي (Location)', 'Location Access'),
                reason: context.qt(
                  'لحساب مواقيت الصلاة الدقيقة وتحديد اتجاه القبلة محلياً. لا يتم إرسال إحداثياتك لأي خادم إطلاقاً.',
                  'To compute precise prayer times and Qibla direction locally. Your coordinates are never sent to any server.',
                ),
                statusText: context.qt('يُحسب محلياً', 'Local Only'),
              ),
              const Divider(height: 1),
              _PermissionItem(
                icon: Icons.notifications_active_rounded,
                iconColor: const Color(0xFF1976D2),
                title: context.qt('الإشعارات (Notifications)', 'Notification Permission'),
                reason: context.qt(
                  'لتشغيل الأذان الصوتي في أوقات الصلوات، وتذكيرات ما قبل الأذان، وأذكار الصباح والمساء، وتنبيه وصول رسالة من بريد بُشرى إن فعّلته.',
                  'To sound the Adhan at prayer times, pre-prayer alerts, and daily morning/evening Azkar, and a notice when a letter from Boshra\'s Post arrives (if you turn it on).',
                ),
                statusText: context.qt('تنبيهات الأذان', 'Adhan Alerts'),
              ),
              const Divider(height: 1),
              _PermissionItem(
                icon: Icons.alarm_on_rounded,
                iconColor: const Color(0xFFE65100),
                title: context.qt('المنبهات الدقيقة (Exact Alarms)', 'Exact Alarm Permission'),
                reason: context.qt(
                  'ضرورية لرفع الأذان بالثانية المحددة حتى لو كان الهاتف في وضع السكون التام.',
                  'Required on Android to trigger the Adhan on the exact second, even when the device is asleep.',
                ),
                statusText: context.qt('دقة الأذان', 'Exact Timing'),
              ),
              const Divider(height: 1),
              _PermissionItem(
                icon: Icons.download_for_offline_rounded,
                iconColor: const Color(0xFF6A1B9A),
                title: context.qt('التخزين والملفات (Storage)', 'Storage Access'),
                reason: context.qt(
                  'لحفظ تلاوات القرآن الكريم الكاملة وسور المصحف للاستماع الخاشع دون اتصال بالإنترنت.',
                  'To save downloaded Quran recitations for offline spiritual listening without internet.',
                ),
                statusText: context.qt('تلاوات أوفلاين', 'Offline Audio'),
              ),
              const Divider(height: 1),
              _PermissionItem(
                icon: Icons.battery_charging_full_rounded,
                iconColor: const Color(0xFF00897B),
                title: context.qt('استثناء تحسين البطارية (Battery Saver)', 'Battery Saver Exclusion'),
                reason: context.qt(
                  'لمنع نظام أندرويد من إيقاف الأذان والتنبيهات في الخلفية لتوفير الطاقة.',
                  'Prevents Android power management from killing or delaying background Adhan alarms.',
                ),
                statusText: context.qt('عمل الخلفية', 'Background Keep-alive'),
              ),
            ],
          ),

          const SizedBox(height: 28),

          // SECTION 2: DATA GUARANTEES
          _SectionHeader(
            icon: Icons.lock_outline_rounded,
            title: context.qt('ضمانات بياناتك وخصوصيتك', 'Data & Privacy Guarantees'),
            subtitle: context.qt('مبادئ ثابتة لا نحيد عنها أبداً:', 'Principles we never compromise on:'),
          ),
          const SizedBox(height: 12),
          _CardContainer(
            padding: const EdgeInsets.all(18),
            children: [
              _GuaranteeRow(
                icon: Icons.cloud_off_rounded,
                title: context.qt('بياناتك ملكك ومخزنة على هاتفك فقط', 'Your Data Stays on Your Device'),
                desc: context.qt(
                  'سجل صلواتك، حديقتك، درجات مسابقة الصحابة، ختماتك، وأذكارك مخزنة محلياً في ذاكرة جهازك فقط ولا ترفع لأي قاعدة بيانات سحابية. الاستثناء الوحيد هو «بريد بُشرى» الاختياري الموضّح أدناه.',
                  'Your prayers, garden progress, sahaba quiz points, khatma plans, and tasbih counts are stored strictly on your local device. The only exception is the optional Boshra\'s Post, explained below.',
                ),
              ),
              const SizedBox(height: 16),
              _GuaranteeRow(
                icon: Icons.money_off_csred_rounded,
                title: context.qt('خالٍ تماماً من الإعلانات والاستغلال', '100% Non-Commercial & Ad-Free'),
                desc: context.qt(
                  'لا توجد أي إعلانات، ولا شبكات تسويقية، ولا حزم برمجية لتحليل السلوك التجاري. التطبيق وقف لوجه الله تعالى.',
                  'No advertising networks, no commercial tracking SDKs, and zero monetization. A pure waqf for the sake of Allah.',
                ),
              ),
              const SizedBox(height: 16),
              _GuaranteeRow(
                icon: Icons.radio_button_checked_rounded,
                title: context.qt('إذاعات وتلاوات مفتوحة ومصرح بها', 'Public & Authorized Relays'),
                desc: context.qt(
                  'الإذاعات والتلاوات تعتمد على بثوث ومصادر إسلامية موثوقة ومفتوحة للعامة دون أي وسائط إعلانية.',
                  'Live Islamic radios and Quran audio are streamed directly from trusted, publicly available Islamic relays.',
                ),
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
                          active
                              ? context.qt('مفعّل', 'Active')
                              : context.qt('غير مفعّل', 'Off'),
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
                        title: context.qt('لا يتصل بالسيرفر قبل موافقتك', 'Zero Server Contact Before Consent'),
                        desc: context.qt(
                          'لا يتم تهيئة Firebase أو إرسال أي رمز إشعارات أو معرف مجهول إلا بعد موافقتك الصريحة داخل ميزة بريد بُشرى.',
                          'Firebase, anonymous sign-in, and push notification tokens are never initialized or sent unless you explicitly opt in to Boshra\'s Post.',
                        ),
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
            title: context.qt('التحكم وإدارة الصلاحيات', 'Manage Permissions'),
          ),
          const SizedBox(height: 12),
          _CardContainer(
            children: [
              _ActionTile(
                icon: Icons.settings_applications_rounded,
                title: context.qt('فتح إعدادات صلاحيات التطبيق', 'Open App Permission Settings'),
                subtitle: context.qt('تعديل إذن الموقع، التخزين، والإشعارات من النظام', 'Modify location, storage, and notification permissions in system settings'),
                onTap: () => AppSettings.openAppSettings(),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.notifications_paused_rounded,
                title: context.qt('إعدادات إشعارات النظام', 'System Notification Settings'),
                subtitle: context.qt('التحكم في قنوات صوت الأذان وشاشات القفل', 'Configure notification channels, Adhan sounds, and lock-screen banners'),
                onTap: () => AppSettings.openAppSettings(type: AppSettingsType.notification),
              ),
              const Divider(height: 1),
              _ActionTile(
                icon: Icons.menu_book_rounded,
                title: context.qt('قراءة الشروط والأحكام الكاملة', 'Read Full Terms & Conditions'),
                subtitle: context.qt('وثيقة الاستخدام الرسمية لتطبيق بُشرى', 'Official usage guidelines and religious content terms'),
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
                    context.qt(
                      'نحن نحرص على خصوصيتك وأمان بياناتك كما نحرص على خصوصيتنا. نسأل الله أن يتقبل منا ومنكم صالح الأعمال.',
                      'We value your privacy and security as we value our own. May Allah accept our collective good deeds.',
                    ),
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
    final isRtl = Directionality.of(context) == TextDirection.rtl;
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
              isRtl ? Icons.arrow_forward_ios_rounded : Icons.arrow_back_ios_new_rounded,
              size: 15,
              color: cs.onSurfaceVariant.withValues(alpha: 0.5),
            ),
          ],
        ),
      ),
    );
  }
}
