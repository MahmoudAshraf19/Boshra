import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../../core/utils/app_locale_utils.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../../quran/data/quran_meta.dart';
import '../../../quran/data/quran_text_source.dart';
import '../../data/hifz_models.dart';
import '../../data/hifz_text.dart';

const Color hifzGold = Color(0xFFDDA15E);
const Color hifzGreen = Color(0xFF4F772D);

String hifzSurahName(int s, bool ar) {
  final m = QuranTextSource.meta(s);
  return ar ? m.name : m.englishName;
}

/// "سورة البقرة · ٣٥–٤٠"  /  "Al-Baqarah · 35–40"
String hifzRangeLabel(int surah, int from, int to, bool ar) {
  final n = hifzSurahName(surah, ar);
  if (from == to) return '$n · ${qNum(from, ar)}';
  return '$n · ${qNum(from, ar)}–${qNum(to, ar)}';
}

String hifzMinutes(int seconds, bool ar) {
  final m = (seconds / 60).round();
  if (m < 60) return ar ? '${qNum(m, true)} د' : '$m min';
  final h = m ~/ 60, r = m % 60;
  return ar ? '${qNum(h, true)} س ${qNum(r, true)} د' : '${h}h ${r}m';
}

String hifzDateLabel(DateTime d, bool ar) {
  const mAr = ['يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو', 'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر'];
  const mEn = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
  return ar ? '${qNum(d.day, true)} ${mAr[d.month - 1]} ${qNum(d.year, true)}' : '${d.day} ${mEn[d.month - 1]} ${d.year}';
}

Color hifzStrengthColor(double v) {
  if (v >= 0.8) return hifzGreen;
  if (v >= 0.55) return const Color(0xFF8FB35A);
  if (v >= 0.35) return hifzGold;
  return const Color(0xFFC0563B);
}

String hifzStrengthLabel(double v, bool ar) {
  if (v >= 0.8) return ar ? 'قوي' : 'Strong';
  if (v >= 0.55) return ar ? 'جيد' : 'Good';
  if (v >= 0.35) return ar ? 'يحتاج مراجعة' : 'Needs review';
  return ar ? 'يتلاشى' : 'Fading';
}

/// Soft card used across the memorisation screens.
class HifzCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final Color? color;
  final VoidCallback? onTap;
  const HifzCard({super.key, required this.child, this.padding = const EdgeInsets.all(16), this.color, this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final box = Container(
      width: double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? cs.primary.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(20),
      ),
      child: child,
    );
    if (onTap == null) return box;
    return InkWell(borderRadius: BorderRadius.circular(20), onTap: onTap, child: box);
  }
}

class HifzSectionTitle extends StatelessWidget {
  final String text;
  final Widget? trailing;
  const HifzSectionTitle(this.text, {super.key, this.trailing});

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(2, 22, 2, 10),
        child: Row(children: [
          Expanded(child: Text(text, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold))),
          if (trailing != null) trailing!,
        ]),
      );
}

class HifzStat extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String value;
  final String label;
  const HifzStat(this.icon, this.color, this.value, this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
      child: Row(children: [
        Icon(icon, color: color, size: 26),
        const SizedBox(width: 10),
        Expanded(
          child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            Text(label, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
          ]),
        ),
      ]),
    );
  }
}

/// Circular progress ring with optional centre content.
class HifzRing extends StatelessWidget {
  final double value; // 0..1
  final double size;
  final double stroke;
  final Color color;
  final Widget? child;
  const HifzRing({super.key, required this.value, this.size = 120, this.stroke = 10, required this.color, this.child});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(alignment: Alignment.center, children: [
        CustomPaint(size: Size(size, size), painter: _RingPainter(value.clamp(0.0, 1.0).toDouble(), color, color.withValues(alpha: 0.14), stroke)),
        if (child != null) child!,
      ]),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double v;
  final Color fg;
  final Color bg;
  final double w;
  _RingPainter(this.v, this.fg, this.bg, this.w);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = Offset(w / 2, w / 2) & Size(size.width - w, size.height - w);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = w
      ..color = bg;
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = w
      ..color = fg;
    canvas.drawArc(rect, 0, math.pi * 2, false, base);
    if (v > 0) canvas.drawArc(rect, -math.pi / 2, math.pi * 2 * v, false, arc);
  }

  @override
  bool shouldRepaint(_RingPainter o) => o.v != v || o.fg != fg || o.bg != bg || o.w != w;
}

/// Quran text with optional hidden words. Hidden words keep their size (so the user sees the
/// length of what is missing) but are drawn as an underline.
class HifzQuranText extends StatelessWidget {
  final List<String> words;
  final Set<int> hidden;
  final double fontSize;
  final Color? color;
  final TextAlign align;
  final int? numberAfter; // append the ayah-number marker
  const HifzQuranText({
    super.key,
    required this.words,
    this.hidden = const {},
    this.fontSize = 26,
    this.color,
    this.align = TextAlign.center,
    this.numberAfter,
  });

  factory HifzQuranText.text(String text, {Key? key, double fontSize = 26, Color? color, TextAlign align = TextAlign.center}) =>
      HifzQuranText(key: key, words: HifzText.words(text), fontSize: fontSize, color: color, align: align);

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final fg = color ?? cs.onSurface;
    final base = TextStyle(fontFamily: 'AmiriQuran', fontSize: fontSize, height: 2.0, color: fg);
    final spans = <InlineSpan>[];
    for (var i = 0; i < words.length; i++) {
      if (hidden.contains(i)) {
        spans.add(TextSpan(
          text: words[i],
          style: base.copyWith(
            color: Colors.transparent,
            decoration: TextDecoration.underline,
            decorationColor: cs.primary.withValues(alpha: 0.55),
            decorationStyle: TextDecorationStyle.dotted,
            decorationThickness: 2,
          ),
        ));
      } else {
        spans.add(TextSpan(text: words[i]));
      }
      if (i != words.length - 1) spans.add(const TextSpan(text: ' '));
    }
    if (numberAfter != null) {
      spans.add(TextSpan(text: '  ﴿${qNum(numberAfter!, true)}﴾', style: TextStyle(color: hifzGold, fontSize: fontSize * 0.8)));
    }
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Text.rich(TextSpan(style: base, children: spans), textAlign: align),
    );
  }
}

/// Bottom sheet: choose one of the 114 surahs (with search). Returns the surah number.
Future<int?> showHifzSurahPicker(BuildContext context, {int? selected}) {
  final l10n = AppLocalizations.of(context)!;
  final lang = Localizations.localeOf(context).languageCode;
  final ar = lang == 'ar';
  return showModalBottomSheet<int>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (ctx) {
      var q = '';
      return StatefulBuilder(builder: (ctx, setS) {
        final list = [
          for (var s = 1; s <= 114; s++)
            if (q.isEmpty ||
                QuranTextSource.meta(s).name.contains(q) ||
                QuranTextSource.meta(s).englishName.toLowerCase().contains(q.toLowerCase()) ||
                '$s' == q)
              s
        ];
        return DraggableScrollableSheet(
          expand: false,
          initialChildSize: 0.85,
          maxChildSize: 0.95,
          builder: (ctx, sc) => Column(children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: TextField(
                decoration: InputDecoration(
                  prefixIcon: const Icon(Icons.search_rounded),
                  hintText: l10n.hifzSearchSurahHint,
                  border: OutlineInputBorder(borderRadius: BorderRadius.circular(16)),
                  isDense: true,
                ),
                onChanged: (v) => setS(() => q = v.trim()),
              ),
            ),
            Expanded(
              child: ListView.builder(
                controller: sc,
                itemCount: list.length,
                itemBuilder: (_, i) {
                  final s = list[i];
                  final m = QuranTextSource.meta(s);
                  return ListTile(
                    leading: CircleAvatar(
                      radius: 16,
                      backgroundColor: Theme.of(ctx).colorScheme.primary.withValues(alpha: 0.12),
                      child: Text(AppLocaleUtils.formatDigits(s, lang), style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
                    ),
                    title: Text(ar ? m.name : m.englishName),
                    subtitle: Text(l10n.ayahsCount(AppLocaleUtils.formatDigits(m.numberOfAyahs, lang))),
                    selected: s == selected,
                    onTap: () => Navigator.pop(ctx, s),
                  );
                },
              ),
            ),
          ]),
        );
      });
    },
  );
}

/// Bottom sheet: choose an ayah number 1..[count].
Future<int?> showHifzAyahPicker(BuildContext context, int count, {int? selected}) {
  final ar = context.isAr;
  return showModalBottomSheet<int>(
    context: context,
    useSafeArea: true,
    isScrollControlled: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
    builder: (ctx) => DraggableScrollableSheet(
      expand: false,
      initialChildSize: 0.6,
      maxChildSize: 0.9,
      builder: (ctx, sc) => GridView.builder(
        controller: sc,
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 64, mainAxisSpacing: 8, crossAxisSpacing: 8),
        itemCount: count,
        itemBuilder: (_, i) {
          final n = i + 1;
          final sel = n == selected;
          final cs = Theme.of(ctx).colorScheme;
          return InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => Navigator.pop(ctx, n),
            child: Container(
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: sel ? cs.primary : cs.primary.withValues(alpha: 0.08),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(qNum(n, ar), style: TextStyle(fontWeight: FontWeight.bold, color: sel ? cs.onPrimary : null)),
            ),
          );
        },
      ),
    ),
  );
}

/// Time-of-day button row used by the settings screen.
Future<TimeOfDay?> pickHifzTime(BuildContext context, int h, int m) =>
    showTimePicker(context: context, initialTime: TimeOfDay(hour: h, minute: m));

String hifzTimeLabel(int h, int m, bool ar) {
  final hh = h % 12 == 0 ? 12 : h % 12;
  final suffix = h < 12 ? (ar ? 'ص' : 'AM') : (ar ? 'م' : 'PM');
  return '${qNum(hh, ar)}:${qNum(m.toString().padLeft(2, '0'), ar)} $suffix';
}

/// Last [n] days as small bars (active / not) — a calm "chain" view.
class HifzWeekStrip extends StatelessWidget {
  final int days;
  final HifzDay Function(DateTime) dayOf;
  const HifzWeekStrip({super.key, this.days = 14, required this.dayOf});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final t = HifzDates.today();
    return Row(children: [
      for (var i = days - 1; i >= 0; i--)
        Expanded(
          child: Builder(builder: (_) {
            final d = HifzDates.addDays(t, -i);
            final day = dayOf(d);
            final active = day.active;
            final strong = day.newAyahs > 0 && day.reviews > 0;
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 2),
              height: 34,
              decoration: BoxDecoration(
                color: !active ? cs.onSurface.withValues(alpha: 0.07) : (strong ? hifzGreen : hifzGreen.withValues(alpha: 0.55)),
                borderRadius: BorderRadius.circular(8),
                border: i == 0 ? Border.all(color: cs.primary, width: 1.5) : null,
              ),
              child: active ? const Icon(Icons.check_rounded, size: 14, color: Colors.white) : null,
            );
          }),
        ),
    ]);
  }
}

/// A small, reusable result dialog for newly unlocked badges.
Future<void> showHifzUnlocked(BuildContext context, List<(IconData, String, String)> badges) async {
  if (badges.isEmpty || !context.mounted) return;
  final l10n = AppLocalizations.of(context)!;
  await showDialog<void>(
    context: context,
    builder: (ctx) => AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      title: Row(children: [
        const Icon(Icons.celebration_rounded, color: hifzGold),
        const SizedBox(width: 8),
        Text(l10n.hifzNewAchievementTitle),
      ]),
      content: Column(mainAxisSize: MainAxisSize.min, children: [
        for (final b in badges)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(backgroundColor: hifzGold.withValues(alpha: 0.2), child: Icon(b.$1, color: hifzGold)),
            title: Text(b.$2, style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(b.$3),
          ),
      ]),
      actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(l10n.alhamdulillahAction))],
    ),
  );
}

/// Number of ayahs → "٥ آيات" / "5 ayahs".
String hifzAyahsLabel(int n, bool ar) {
  if (!ar) return n == 1 ? '1 ayah' : '$n ayahs';
  if (n == 1) return 'آية';
  if (n == 2) return 'آيتان';
  if (n <= 10) return '${qNum(n, true)} آيات';
  return '${qNum(n, true)} آية';
}

String hifzPercent(double v, bool ar) => '${qNum((v * 100).floor(), ar)}%';

int hifzTotalAyahs() => QuranMeta.totalAyahs;
