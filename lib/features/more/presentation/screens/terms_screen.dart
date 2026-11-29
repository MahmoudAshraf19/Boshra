import 'package:flutter/material.dart';
import 'package:flutter_markdown/flutter_markdown.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:boshra/features/quran/data/quran_i18n.dart';
import '../../../../core/providers/locale_provider.dart';
import '../../../post/data/post_store.dart';
import '../../../post/data/post_strings.dart';
import '../../../post/presentation/post_screen.dart';
import 'terms_data.dart';

/// Professional, localizable Terms & Conditions screen for Boshra.
class TermsScreen extends StatelessWidget {
  const TermsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bgColor = isDark ? const Color(0xFF141A14) : cs.surface;
    final currentLang = context.watch<LocaleProvider>().locale.languageCode;
    final termsMarkdown = TermsData.localizedTerms[currentLang] ?? TermsData.localizedTerms['en']!;
    final ps = PostStrings.of(context);
    final birdName = PostStore.instance.birdName;

    return Scaffold(
      backgroundColor: bgColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        title: Text(
          context.qt('الشروط والأحكام', 'Terms & Conditions'),
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 19),
        ),
      ),
      body: ListView(
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 36),
        children: [
          // HIGHLIGHT OVERVIEW CARD
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [cs.primary.withValues(alpha: 0.22), cs.surfaceContainerHighest]
                    : [cs.primary.withValues(alpha: 0.1), cs.primaryContainer.withValues(alpha: 0.3)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: cs.primary.withValues(alpha: 0.25), width: 1.5),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: cs.primary.withValues(alpha: 0.15),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.article_rounded, color: cs.primary, size: 26),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            context.qt('وثيقة الاستخدام الرسمية', 'Official Terms of Use'),
                            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            context.qt('تطبيق بُشرى • آخر تحديث: نوفمبر 2026', 'Boshra App • Updated: November 2026'),
                            style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Text(
                  context.qt(
                    'ملخص المبادئ الأساسية:',
                    'Key Principles Summary:',
                  ),
                  style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _Pill(text: context.qt('✨ مجاني 100% لوجه الله', '✨ 100% Free Waqf')),
                    _Pill(text: context.qt('🚫 خلو تام من الإعلانات', '🚫 Zero Ads Ever')),
                    _Pill(text: context.qt('🔒 حماية كاملة للخصوصية', '🔒 Complete Privacy')),
                    _Pill(text: context.qt('📖 محتوى شرعي مراجع', '📖 Verified Content')),
                    _Pill(text: context.qt('🕊️ بريد بُشرى اختياري', '🕊️ Optional Boshra\'s Post')),
                  ],
                ),
              ],
            ),
          ),

          const SizedBox(height: 18),

          // BOSHRA'S POST GUIDELINES CARD (UGC & SAFETY)
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: isDark ? cs.surfaceContainerHighest.withValues(alpha: 0.45) : Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: cs.primary.withValues(alpha: 0.25)),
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
              children: [
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(9),
                      decoration: BoxDecoration(
                        color: cs.primary.withValues(alpha: 0.12),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(Icons.mail_rounded, color: cs.primary, size: 22),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            ps.t('pv_title', name: birdName),
                            style: const TextStyle(fontSize: 15.5, fontWeight: FontWeight.bold),
                          ),
                          Text(
                            context.qt('قواعد الاستخدام والمحتوى الآمن', 'Usage & Safe Content Guidelines'),
                            style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                _PostRuleItem(
                  icon: Icons.edit_note_rounded,
                  text: ps.t('pv_p3'),
                ),
                const SizedBox(height: 10),
                _PostRuleItem(
                  icon: Icons.shield_outlined,
                  text: context.qt(
                    'تُفحص الرسائل تلقائيًا لمنع الألفاظ غير اللائقة وبيانات التواصل والروابط والأسماء، ويحق للمستلم الإبلاغ عن أي رسالة لإزالتها فورًا وحظر المسيء عند تكرار المخالفات.',
                    'Letters are screened automatically to block offensive language, personal info, links, and names. Recipients can report any letter for immediate removal; repeat offenders are blocked.',
                  ),
                ),
                const SizedBox(height: 10),
                _PostRuleItem(
                  icon: Icons.auto_delete_outlined,
                  text: ps.t('pv_p2'),
                ),
                const SizedBox(height: 10),
                _PostRuleItem(
                  icon: Icons.tune_rounded,
                  text: ps.t('pv_p4'),
                ),
                const SizedBox(height: 14),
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
          ),

          const SizedBox(height: 18),

          // TERMS CONTENT CONTAINER
          Container(
            padding: const EdgeInsets.all(20),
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
            child: MarkdownBody(
              data: termsMarkdown,
              selectable: true,
              styleSheet: MarkdownStyleSheet(
                p: TextStyle(
                  fontSize: 14.5,
                  height: 1.7,
                  color: cs.onSurface,
                ),
                h1: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: cs.primary,
                  height: 1.6,
                ),
                h2: TextStyle(
                  fontSize: 19,
                  fontWeight: FontWeight.bold,
                  color: cs.primary,
                  height: 1.5,
                ),
                h3: TextStyle(
                  fontSize: 16.5,
                  fontWeight: FontWeight.w700,
                  color: cs.primary,
                  height: 1.5,
                ),
                listBullet: TextStyle(
                  color: cs.primary,
                  fontSize: 14,
                ),
                strong: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: cs.onSurface,
                ),
                blockquote: TextStyle(
                  color: cs.onSurfaceVariant,
                  fontSize: 13.5,
                  fontStyle: FontStyle.italic,
                ),
              ),
            ),
          ),

          const SizedBox(height: 24),

          // CONTACT DEVELOPER CARD
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: cs.surfaceContainerLow,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.3)),
            ),
            child: Row(
              children: [
                Icon(Icons.mail_outline_rounded, color: cs.primary, size: 24),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        context.qt('أي استفسار بخصوص الشروط؟', 'Have questions about these terms?'),
                        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        'mahmoudashraf.eng19@gmail.com',
                        style: TextStyle(fontSize: 12.5, color: cs.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                FilledButton.tonal(
                  onPressed: () async {
                    final uri = Uri.parse('mailto:mahmoudashraf.eng19@gmail.com?subject=Boshra%20Terms%20Inquiry');
                    if (await canLaunchUrl(uri)) {
                      await launchUrl(uri);
                    }
                  },
                  child: Text(context.qt('مراسلة', 'Email')),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _PostRuleItem extends StatelessWidget {
  final IconData icon;
  final String text;
  const _PostRuleItem({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 18, color: cs.primary),
        const SizedBox(width: 10),
        Expanded(
          child: Text(
            text,
            style: TextStyle(fontSize: 13, height: 1.5, color: cs.onSurfaceVariant),
          ),
        ),
      ],
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  const _Pill({required this.text});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: cs.surface.withValues(alpha: 0.9),
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: cs.primary.withValues(alpha: 0.2)),
      ),
      child: Text(
        text,
        style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: cs.primary),
      ),
    );
  }
}
