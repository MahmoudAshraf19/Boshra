import 'package:flutter/material.dart';
import '../../data/quran_i18n.dart';
import '../../data/quran_text_source.dart';
import '../../data/reader_settings.dart';
import '../../data/tajweed/tajweed_source.dart';

/// Reading appearance: background (incl. "sky" = warm night mode from real sunset), font, size,
/// line spacing, tajweed colours, auto-scroll and focus mode.
Future<void> showReaderAppearanceSheet(BuildContext host) {
  return showModalBottomSheet<void>(
    context: host,
    isScrollControlled: true,
    useSafeArea: true,
    showDragHandle: true,
    builder: (_) => const _AppearanceSheet(),
  );
}

class _AppearanceSheet extends StatelessWidget {
  const _AppearanceSheet();

  static String _themeAr(ReaderTheme t) => switch (t) {
        ReaderTheme.auto => 'تلقائي',
        ReaderTheme.paper => 'ورقي دافئ',
        ReaderTheme.warmNight => 'ليل دافئ',
        ReaderTheme.black => 'أسود',
        ReaderTheme.sky => 'مع السماء',
      };
  static String _themeEn(ReaderTheme t) => switch (t) {
        ReaderTheme.auto => 'Auto',
        ReaderTheme.paper => 'Warm paper',
        ReaderTheme.warmNight => 'Warm night',
        ReaderTheme.black => 'Black',
        ReaderTheme.sky => 'Follow the sky',
      };

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final sample = QuranTextSource.surah(1).ayahs[1].text;

    Widget title(String t) => Padding(
          padding: const EdgeInsets.only(top: 18, bottom: 8),
          child: Text(t, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
        );

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
      child: SingleChildScrollView(
        child: AnimatedBuilder(
          animation: Listenable.merge([ReaderSettings.look, ReaderSettings.autoScroll, ReaderSettings.focus]),
          builder: (context, _) {
            final p = ReaderSettings.paletteOf(context);
            final fam = ReaderSettings.fontFamily.value;
            return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              // live preview
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                    color: p.bg, borderRadius: BorderRadius.circular(16), border: Border.all(color: cs.outlineVariant)),
                child: Text(sample,
                    textAlign: TextAlign.center,
                    textDirection: TextDirection.rtl,
                    style: TextStyle(
                        fontFamily: fam.isEmpty ? null : fam,
                        fontSize: ReaderSettings.fontSize.value,
                        height: ReaderSettings.lineHeight.value,
                        color: p.fg)),
              ),

              title(context.qt('الخلفية', 'Background')),
              Wrap(spacing: 8, runSpacing: 4, children: [
                for (final t in ReaderTheme.values)
                  ChoiceChip(
                    label: Text(ar ? _themeAr(t) : _themeEn(t)),
                    selected: ReaderSettings.theme.value == t,
                    onSelected: (_) => ReaderSettings.setTheme(t),
                  ),
              ]),
              if (ReaderSettings.theme.value == ReaderTheme.sky)
                Padding(
                  padding: const EdgeInsets.only(top: 6),
                  child: Text(
                      context.qt('يتحوّل تلقائيًا لخلفية ليلية دافئة بعد المغرب وحتى الفجر حسب موقعك.',
                          'Switches to a warm night page after Maghrib until Fajr, based on your location.'),
                      style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
                ),

              title(context.qt('الخط', 'Font')),
              Wrap(spacing: 8, children: [
                for (final f in ReaderSettings.fonts)
                  ChoiceChip(
                    label: Text(ar ? f.$2 : f.$3),
                    selected: fam == f.$1,
                    onSelected: (_) => ReaderSettings.setFontFamily(f.$1),
                  ),
              ]),

              title(context.qt('حجم الخط', 'Font size')),
              Slider(
                value: ReaderSettings.fontSize.value,
                min: ReaderSettings.minFont,
                max: ReaderSettings.maxFont,
                divisions: 11,
                label: ReaderSettings.fontSize.value.round().toString(),
                onChanged: ReaderSettings.setFontSize,
              ),
              title(context.qt('تباعد الأسطر', 'Line spacing')),
              Slider(
                value: ReaderSettings.lineHeight.value,
                min: ReaderSettings.minLine,
                max: ReaderSettings.maxLine,
                divisions: 12,
                label: ReaderSettings.lineHeight.value.toStringAsFixed(1),
                onChanged: ReaderSettings.setLineHeight,
              ),

              const Divider(height: 28),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(context.qt('تلوين أحكام التجويد', 'Tajweed colours')),
                subtitle: Text(context.qt('الألوان من نص تجويد موثوق (انظر الإعداد في ملاحظات التحديث).',
                    'Colours come from a vetted tajweed text (see the setup note).')),
                value: ReaderSettings.tajweed.value,
                onChanged: (v) async {
                  if (!v) {
                    await ReaderSettings.setTajweed(false);
                    return;
                  }
                  final ok = await TajweedSource.ensureLoaded();
                  if (!context.mounted) return;
                  if (ok) {
                    await ReaderSettings.setTajweed(true);
                  } else {
                    showDialog<void>(
                      context: context,
                      builder: (ctx) => AlertDialog(
                        title: Text(ctx.qt('بيانات التجويد غير مضافة', 'Tajweed data not installed')),
                        content: Text(ctx.qt(
                            'لتفعيل الميزة أضف الملف assets/quran/quran-tajweed.json (نسخة quran-tajweed من AlQuran.cloud) '
                                'وسجّله في pubspec.yaml. لا يتم تخمين أحكام التجويد برمجيًا حفاظًا على الدقة.',
                            'To enable it, add assets/quran/quran-tajweed.json (the quran-tajweed edition from AlQuran.cloud) '
                                'and list it in pubspec.yaml. Tajweed rules are never guessed by code, to keep them accurate.')),
                        actions: [TextButton(onPressed: () => Navigator.pop(ctx), child: Text(ctx.qt('حسنًا', 'OK')))],
                      ),
                    );
                  }
                },
              ),
              if (ReaderSettings.tajweed.value && TajweedSource.available)
                Wrap(spacing: 10, runSpacing: 6, children: [
                  for (final l in TajweedSource.legend)
                    Row(mainAxisSize: MainAxisSize.min, children: [
                      Container(
                          width: 12,
                          height: 12,
                          decoration: BoxDecoration(color: TajweedSource.groupColors[l.$1], shape: BoxShape.circle)),
                      const SizedBox(width: 4),
                      Text(ar ? l.$2 : l.$3, style: const TextStyle(fontSize: 12)),
                    ]),
                ]),

              const Divider(height: 28),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(context.qt('قراءة تلقائية (سكرول)', 'Auto-scroll')),
                value: ReaderSettings.autoScroll.value > 0,
                onChanged: (v) => ReaderSettings.setAutoScroll(v ? ReaderSettings.lastAutoSpeed : 0),
              ),
              if (ReaderSettings.autoScroll.value > 0)
                Row(children: [
                  const Icon(Icons.speed_rounded, size: 18),
                  Expanded(
                    child: Slider(
                      value: ReaderSettings.autoScroll.value.clamp(10, 160),
                      min: 10,
                      max: 160,
                      divisions: 15,
                      label: '${ReaderSettings.autoScroll.value.round()}',
                      onChanged: ReaderSettings.setAutoScroll,
                    ),
                  ),
                ]),
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(context.qt('وضع التركيز', 'Focus mode')),
                subtitle: Text(context.qt('يخفي الشريط العلوي والسفلي. اضغط زر العين للعودة.',
                    'Hides the top and bottom bars. Tap the eye button to return.')),
                value: ReaderSettings.focus.value,
                onChanged: (v) {
                  ReaderSettings.focus.value = v;
                  if (v) Navigator.pop(context);
                },
              ),
            ]);
          },
        ),
      ),
    );
  }
}
