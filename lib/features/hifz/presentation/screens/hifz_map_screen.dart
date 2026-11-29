import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../../quran/data/quran_meta.dart';
import '../../data/hifz_achievements.dart';
import '../../data/hifz_models.dart';
import '../../data/hifz_store.dart';
import '../widgets/hifz_flow.dart';
import '../widgets/hifz_widgets.dart';
import 'hifz_review_screen.dart';

/// "My memorisation": all 114 surahs coloured by how strong they are, juz progress,
/// per-portion details, and a way to add what the user already knows.
class HifzMapScreen extends StatefulWidget {
  const HifzMapScreen({super.key});

  @override
  State<HifzMapScreen> createState() => _HifzMapScreenState();
}

class _HifzMapScreenState extends State<HifzMapScreen> {
  final _store = HifzStore.instance;
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _store.load().then((_) {
      if (mounted) setState(() => _ready = true);
    });
  }

  /// 0..1 strength of a surah (weighted by memorised ayahs), or null when nothing is memorised.
  double? _surahStrength(int s) {
    final now = DateTime.now();
    var w = 0.0, c = 0;
    for (final it in _store.itemsOfSurah(s)) {
      w += it.strength(now) * it.count;
      c += it.count;
    }
    return c == 0 ? null : w / c;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.qt('خريطة حفظي', 'My memorisation')), centerTitle: true),
      floatingActionButton: FloatingActionButton.extended(
        icon: const Icon(Icons.playlist_add_rounded),
        label: Text(context.qt('أضف ما أحفظه', 'Add what I know')),
        onPressed: _import,
      ),
      body: !_ready ? const Center(child: CircularProgressIndicator()) : ListenableBuilder(listenable: _store, builder: (c, _) => _body(c)),
    );
  }

  Widget _body(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final mem = _store.memorizedAyahs;
    return ListView(padding: const EdgeInsets.fromLTRB(16, 12, 16, 96), children: [
      HifzCard(
        child: Row(children: [
          HifzRing(
            value: _store.memorizedFraction,
            size: 88,
            stroke: 9,
            color: hifzGreen,
            child: Text(hifzPercent(_store.memorizedFraction, ar), style: const TextStyle(fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('${qNum(mem, ar)} / ${qNum(QuranMeta.totalAyahs, ar)} ${context.qt('آية', 'ayahs')}', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
              const SizedBox(height: 2),
              Text('${qNum(_store.completedJuz, ar)} ${context.qt('جزء كامل', 'full juz')}  ·  ${qNum(_store.completedSurahs, ar)} ${context.qt('سورة كاملة', 'full surahs')}', style: TextStyle(color: cs.onSurfaceVariant)),
              const SizedBox(height: 2),
              Text('${context.qt('قوة الحفظ', 'Strength')}: ${hifzPercent(_store.averageStrength, ar)}', style: TextStyle(color: cs.onSurfaceVariant)),
            ]),
          ),
        ]),
      ),
      HifzSectionTitle(context.qt('الأجزاء', 'Juz')),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 6, mainAxisSpacing: 8, crossAxisSpacing: 8, childAspectRatio: 1),
        itemCount: 30,
        itemBuilder: (_, i) {
          final cov = _store.juzCoverage(i + 1);
          return Container(
            decoration: BoxDecoration(
              color: Color.lerp(cs.onSurface.withValues(alpha: 0.06), hifzGreen, cov.clamp(0.0, 1.0).toDouble()),
              borderRadius: BorderRadius.circular(12),
            ),
            alignment: Alignment.center,
            child: Text(qNum(i + 1, ar), style: TextStyle(fontWeight: FontWeight.bold, color: cov > 0.55 ? Colors.white : null)),
          );
        },
      ),
      HifzSectionTitle(context.qt('السور', 'Surahs'), trailing: Text(context.qt('اضغط على سورة للتفاصيل', 'Tap a surah'), style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant))),
      GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 3, mainAxisSpacing: 8, crossAxisSpacing: 8, childAspectRatio: 1.9),
        itemCount: 114,
        itemBuilder: (_, i) {
          final s = i + 1;
          final n = QuranMeta.ayahCount(s);
          final m = _store.memorizedInSurah(s);
          final st = _surahStrength(s);
          final col = st == null ? cs.onSurface.withValues(alpha: 0.35) : hifzStrengthColor(st);
          return InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => _surahSheet(s),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(color: col.withValues(alpha: st == null ? 0.07 : 0.16), borderRadius: BorderRadius.circular(14)),
              child: Column(mainAxisAlignment: MainAxisAlignment.center, crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${qNum(s, ar)}. ${hifzSurahName(s, ar)}', maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 12.5, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(value: m / n, minHeight: 5, color: col, backgroundColor: col.withValues(alpha: 0.15)),
                ),
              ]),
            ),
          );
        },
      ),
    ]);
  }

  // ───────────────────────────── per-surah sheet ─────────────────────────────

  void _surahSheet(int s) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => ListenableBuilder(
        listenable: _store,
        builder: (ctx, _) {
          final ar = ctx.isAr;
          final cs = Theme.of(ctx).colorScheme;
          final items = _store.itemsOfSurah(s);
          final now = DateTime.now();
          return ListView(shrinkWrap: true, padding: const EdgeInsets.all(20), children: [
            Text(hifzSurahName(s, ar), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            Text('${qNum(_store.memorizedInSurah(s), ar)} / ${qNum(QuranMeta.ayahCount(s), ar)} ${ctx.qt('آية محفوظة', 'ayahs memorised')}', style: TextStyle(color: cs.onSurfaceVariant)),
            const SizedBox(height: 12),
            if (items.isEmpty)
              Text(ctx.qt('لا يوجد محفوظ في هذه السورة بعد.', 'Nothing memorised in this surah yet.')),
            for (final it in items)
              Card(
                elevation: 0,
                color: cs.primary.withValues(alpha: 0.06),
                child: ListTile(
                  title: Text('${ctx.qt('الآيات', 'Ayahs')} ${qNum(it.from, ar)}–${qNum(it.to, ar)}'),
                  subtitle: Text(
                      '${hifzStrengthLabel(it.strength(now), ar)}  ·  ${ctx.qt('المراجعة', 'next')}: ${it.isDue(now) ? ctx.qt('الآن', 'now') : hifzDateLabel(HifzDates.parse(it.dueKey), ar)}'),
                  leading: Icon(Icons.circle, size: 14, color: hifzStrengthColor(it.strength(now))),
                  trailing: Row(mainAxisSize: MainAxisSize.min, children: [
                    IconButton(
                      tooltip: ctx.qt('راجع', 'Review'),
                      icon: const Icon(Icons.repeat_rounded),
                      onPressed: () {
                        Navigator.pop(ctx);
                        Navigator.of(context).push(MaterialPageRoute(builder: (_) => HifzReviewScreen(items: [it])));
                      },
                    ),
                    IconButton(
                      tooltip: ctx.qt('حذف', 'Delete'),
                      icon: const Icon(Icons.delete_outline_rounded),
                      onPressed: () async {
                        final ok = await showDialog<bool>(
                          context: ctx,
                          builder: (d) => AlertDialog(
                            title: Text(ctx.qt('حذف من المحفوظ؟', 'Remove from memorised?')),
                            content: Text(ctx.qt('سيُحذف هذا المقطع من نظام المراجعة.', 'This portion will leave the review system.')),
                            actions: [
                              TextButton(onPressed: () => Navigator.pop(d, false), child: Text(ctx.qt('إلغاء', 'Cancel'))),
                              TextButton(onPressed: () => Navigator.pop(d, true), child: Text(ctx.qt('حذف', 'Delete'))),
                            ],
                          ),
                        );
                        if (ok == true) {
                          await _store.deleteItem(it);
                          await _store.flush();
                          hifzReschedule();
                        }
                      },
                    ),
                  ]),
                ),
              ),
          ]);
        },
      ),
    );
  }

  // ───────────────────────────── import what the user already knows ─────────────────────────────

  Future<void> _import() async {
    var a = 78, b = 114, level = 1;
    final ok = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(24))),
      builder: (ctx) => StatefulBuilder(builder: (ctx, setS) {
        final ar = ctx.isAr;
        Widget presets(String label, int x, int y) => ActionChip(label: Text(label), onPressed: () => setS(() {
              a = x;
              b = y;
            }));
        return Padding(
          padding: EdgeInsets.fromLTRB(20, 20, 20, 20 + MediaQuery.of(ctx).viewInsets.bottom),
          child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(ctx.qt('أضف ما تحفظه مسبقًا', 'Add what you already know'), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(ctx.qt('نقسّمه إلى مقاطع ونوزّع مراجعتها على الأيام القادمة كي لا تتراكم عليك.', 'We split it into portions and spread the first reviews over the coming days so they do not pile up.'),
                style: TextStyle(color: Theme.of(ctx).colorScheme.onSurfaceVariant, fontSize: 13)),
            const SizedBox(height: 12),
            Wrap(spacing: 8, children: [
              presets(ctx.qt('جزء عمّ', 'Juz Amma'), 78, 114),
              presets(ctx.qt('الجزء ٢٩', 'Juz 29'), 67, 77),
              presets(ctx.qt('البقرة', 'Al-Baqarah'), 2, 2),
              presets(ctx.qt('الكهف', 'Al-Kahf'), 18, 18),
              presets(ctx.qt('يس', 'Ya-Sin'), 36, 36),
            ]),
            const SizedBox(height: 10),
            Row(children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: () async {
                    final s = await showHifzSurahPicker(ctx, selected: a);
                    if (s != null) setS(() {
                      a = s;
                      if (b < a) b = a;
                    });
                  },
                  child: Text('${ctx.qt('من', 'From')} ${hifzSurahName(a, ar)}', overflow: TextOverflow.ellipsis),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: OutlinedButton(
                  onPressed: () async {
                    final s = await showHifzSurahPicker(ctx, selected: b);
                    if (s != null) setS(() {
                      b = s;
                      if (a > b) a = b;
                    });
                  },
                  child: Text('${ctx.qt('إلى', 'To')} ${hifzSurahName(b, ar)}', overflow: TextOverflow.ellipsis),
                ),
              ),
            ]),
            const SizedBox(height: 12),
            Text(ctx.qt('كيف حفظك لها؟', 'How well do you know it?')),
            const SizedBox(height: 6),
            Wrap(spacing: 8, children: [
              for (final l in [(0, ctx.qt('ضعيف', 'Weak')), (1, ctx.qt('متوسط', 'Medium')), (2, ctx.qt('قوي', 'Strong'))])
                ChoiceChip(label: Text(l.$2), selected: level == l.$1, onSelected: (_) => setS(() => level = l.$1)),
            ]),
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(ctx.qt('أضف', 'Add')),
            ),
          ]),
        );
      }),
    );
    if (ok != true || !mounted) return;
    final lo = math.min(a, b), hi = math.max(a, b);
    final n = await _store.importRange(QuranMeta.globalAyah(lo, 1), QuranMeta.globalAyah(hi, QuranMeta.ayahCount(hi)), level: level);
    await _store.checkAchievements();
    await _store.flush();
    hifzReschedule();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      content: Text(n == 0
          ? context.qt('كل هذا النطاق مضاف مسبقًا.', 'This range was already added.')
          : context.qt('أُضيف ${qNum(n, true)} مقطعًا إلى مراجعتك 💚', '$n portions added to your reviews 💚')),
    ));
  }
}
