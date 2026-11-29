import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../quran/data/quran_text_source.dart';
import '../../quran/data/quran_text_utils.dart';
import '../../quran/presentation/screens/quran_screen.dart';
import '../../tracker/presentation/widgets/bushra_bird.dart';
import '../data/bushra_gifts.dart';
import '../data/bushra_life.dart';
import '../data/bushra_strings.dart';

const _gold = Color(0xFFDDA15E);
const _terra = Color(0xFFBC6C25);

String _lang(BuildContext c) => Localizations.localeOf(c).languageCode;

// =========================================================================== gift card
/// One gift: an ayah (text read from the bundled Quran) or a sourced hadith.
class BushraGiftCard extends StatelessWidget {
  final String id;
  final bool compact;
  const BushraGiftCard({super.key, required this.id, this.compact = false});

  @override
  Widget build(BuildContext context) {
    final g = BushraGifts.byId(id);
    if (g == null) return const SizedBox.shrink();
    final cs = Theme.of(context).colorScheme;
    final lang = _lang(context);
    final s = BushraStrings.of(lang);

    String arabic;
    String source;
    String? translation;
    if (g.isAyah) {
      final surah = QuranTextSource.surah(g.surah);
      final a = surah.ayahs[g.ayah - 1];
      arabic = '﴿ ${QuranText.stripBismillah(a.text, surahNumber: g.surah, ayahNumber: g.ayah)} ﴾';
      source = '${surah.name} · ${g.ayah}';
    } else {
      arabic = '« ${g.hadithAr} »';
      final nums = RegExp(r'\d+').allMatches(g.ref ?? '').map((m) => m.group(0)).join(' · ');
      source = lang == 'ar' ? '${s.t(g.srcKey!)} · ${g.ref}' : '${s.t(g.srcKey!)} · $nums';
      translation = g.translation(lang);
    }

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(compact ? 14 : 18),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: _gold.withValues(alpha: 0.5)),
      ),
      child: Column(mainAxisSize: MainAxisSize.min, children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
          decoration: BoxDecoration(color: _gold.withValues(alpha: 0.2), borderRadius: BorderRadius.circular(10)),
          child: Text(s.t(g.isAyah ? 'g_ayah' : 'g_hadith'), style: const TextStyle(fontSize: 11.5, fontWeight: FontWeight.w800, color: _terra)),
        ),
        const SizedBox(height: 12),
        Text(
          arabic,
          textAlign: TextAlign.center,
          textDirection: TextDirection.rtl,
          style: TextStyle(
            fontFamily: g.isAyah ? 'AmiriQuran' : null,
            fontSize: compact ? 19 : (g.isAyah ? 24 : 22),
            height: 1.9,
            fontWeight: g.isAyah ? FontWeight.normal : FontWeight.w600,
          ),
          maxLines: compact ? 4 : null,
          overflow: compact ? TextOverflow.ellipsis : null,
        ),
        if (translation != null && !compact) ...[
          const SizedBox(height: 10),
          Text(translation, textAlign: TextAlign.center, style: TextStyle(fontSize: 14, height: 1.5, color: cs.onSurfaceVariant)),
        ],
        const SizedBox(height: 10),
        Text(source, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
        if (g.isAyah && !compact) ...[
          const SizedBox(height: 6),
          TextButton.icon(
            onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => QuranScreen(initialSurah: g.surah, initialAyah: g.ayah))),
            icon: const Icon(Icons.menu_book_rounded, size: 18),
            label: Text(s.t('g_read')),
          ),
        ],
      ]),
    );
  }
}

// =========================================================================== sheets
Future<void> showGiftSheet(BuildContext context, {required List<String> ids, required bool welcome, required String name}) {
  HapticFeedback.mediumImpact();
  return showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    builder: (_) => _GiftSheet(ids: ids, welcome: welcome, name: name),
  );
}

class _GiftSheet extends StatefulWidget {
  final List<String> ids;
  final bool welcome;
  final String name;
  const _GiftSheet({required this.ids, required this.welcome, required this.name});

  @override
  State<_GiftSheet> createState() => _GiftSheetState();
}

class _GiftSheetState extends State<_GiftSheet> {
  final PageController _pc = PageController();
  int _page = 0;

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = BushraStrings.of(_lang(context));
    final cs = Theme.of(context).colorScheme;
    final h = MediaQuery.of(context).size.height;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const BushraBird(mood: BirdMood.happy, size: 84),
          const SizedBox(height: 6),
          Text(widget.welcome ? s.t('ret_title') : s.t('g_title', name: widget.name),
              textAlign: TextAlign.center, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
          if (widget.welcome) ...[
            const SizedBox(height: 4),
            Text(s.t('ret_sub'), textAlign: TextAlign.center, style: TextStyle(fontSize: 13.5, height: 1.4, color: cs.onSurfaceVariant)),
          ],
          const SizedBox(height: 14),
          SizedBox(
            height: (h * 0.36).clamp(240.0, 330.0),
            child: PageView.builder(
              controller: _pc,
              itemCount: widget.ids.length,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.symmetric(horizontal: 4),
                child: SingleChildScrollView(child: BushraGiftCard(id: widget.ids[i])),
              ),
            ),
          ),
          if (widget.ids.length > 1) ...[
            const SizedBox(height: 10),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              for (var i = 0; i < widget.ids.length; i++)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  margin: const EdgeInsets.symmetric(horizontal: 3),
                  width: i == _page ? 18 : 7,
                  height: 7,
                  decoration: BoxDecoration(color: i == _page ? _gold : cs.outlineVariant, borderRadius: BorderRadius.circular(4)),
                ),
            ]),
          ],
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            height: 46,
            child: FilledButton(
              onPressed: () => Navigator.pop(context),
              style: FilledButton.styleFrom(backgroundColor: _gold, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              child: Text(s.t('g_thanks', name: widget.name), style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ),
        ]),
      ),
    );
  }
}

Future<void> showAnniversarySheet(BuildContext context, {required int years, required String name}) {
  HapticFeedback.mediumImpact();
  return showModalBottomSheet(
    context: context,
    showDragHandle: true,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    builder: (ctx) {
      final s = BushraStrings.of(_lang(ctx));
      final life = BushraLifeStore.instance;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            const BushraBird(mood: BirdMood.happy, size: 96),
            const SizedBox(height: 8),
            Text('${s.t('j_anniv', y: years)} 🤍', textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
            const SizedBox(height: 2),
            Text(s.t('anniv_sub'), style: TextStyle(color: Theme.of(ctx).colorScheme.onSurfaceVariant)),
            const SizedBox(height: 16),
            Row(children: [
              Expanded(child: _StatTile(value: '${life.opened}', label: s.t('j_days'), icon: Icons.wb_sunny_rounded)),
              const SizedBox(width: 10),
              Expanded(child: _StatTile(value: '${life.lifetimePrayers}', label: s.t('j_prayers'), icon: Icons.mosque_rounded)),
            ]),
            const SizedBox(height: 16),
            SizedBox(
              width: double.infinity,
              height: 46,
              child: FilledButton(
                onPressed: () => Navigator.pop(ctx),
                style: FilledButton.styleFrom(backgroundColor: _gold, foregroundColor: Colors.white, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                child: Text(s.t('g_thanks', name: name), style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
            ),
          ]),
        ),
      );
    },
  );
}

class _StatTile extends StatelessWidget {
  final String value, label;
  final IconData icon;
  const _StatTile({required this.value, required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 10),
      decoration: BoxDecoration(color: cs.surfaceContainerHighest.withValues(alpha: 0.5), borderRadius: BorderRadius.circular(18)),
      child: Column(children: [
        Icon(icon, color: _terra, size: 22),
        const SizedBox(height: 4),
        Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
        Text(label, textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
      ]),
    );
  }
}

// =========================================================================== journal
class BushraJournalScreen extends StatefulWidget {
  final String name;
  const BushraJournalScreen({super.key, required this.name});

  @override
  State<BushraJournalScreen> createState() => _BushraJournalScreenState();
}

class _BushraJournalScreenState extends State<BushraJournalScreen> {
  final BushraLifeStore _life = BushraLifeStore.instance;

  @override
  void initState() {
    super.initState();
    _life.addListener(_r);
  }

  void _r() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _life.removeListener(_r);
    super.dispose();
  }

  (String, IconData) _describe(BushraStrings s, String id) {
    if (id == 'met') return (s.t('j_met'), Icons.favorite_rounded);
    if (id == 'first_prayer') return (s.t('j_first_prayer'), Icons.mosque_rounded);
    if (id == 'first_khatma') return (s.t('j_first_khatma'), Icons.menu_book_rounded);
    if (id == 'first_hifz') return (s.t('j_first_hifz'), Icons.psychology_rounded);
    if (id.startsWith('ram:')) return (s.t('j_ramadan', y: int.tryParse(id.substring(4))), Icons.nightlight_round);
    if (id.startsWith('streak:')) return (s.t('j_streak', n: int.tryParse(id.substring(7))), Icons.local_fire_department_rounded);
    if (id.startsWith('anniv:')) return (s.t('j_anniv', y: int.tryParse(id.substring(6))), Icons.cake_rounded);
    return (id, Icons.star_rounded);
  }

  @override
  Widget build(BuildContext context) {
    final lang = _lang(context);
    final s = BushraStrings.of(lang);
    final cs = Theme.of(context).colorScheme;
    final loc = MaterialLocalizations.of(context);

    final entries = _life.moments.entries.toList()
      ..sort((a, b) {
        if (a.value.isEmpty && b.value.isNotEmpty) return -1;
        if (b.value.isEmpty && a.value.isNotEmpty) return 1;
        return a.value.compareTo(b.value);
      });

    return Scaffold(
      appBar: AppBar(title: Text(s.t('j_title', name: widget.name)), centerTitle: true),
      body: ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 32), children: [
        // header: her + the numbers (they only ever grow)
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: cs.surfaceContainerHighest.withValues(alpha: 0.45), borderRadius: BorderRadius.circular(24)),
          child: Row(children: [
            const BushraBird(mood: BirdMood.idle, size: 78),
            const SizedBox(width: 12),
            Expanded(child: _StatTile(value: '${_life.opened}', label: s.t('j_days'), icon: Icons.wb_sunny_rounded)),
            const SizedBox(width: 8),
            Expanded(child: _StatTile(value: '${_life.lifetimePrayers}', label: s.t('j_prayers'), icon: Icons.mosque_rounded)),
          ]),
        ),
        if (_life.hasPending) ...[
          const SizedBox(height: 12),
          FilledButton.icon(
            onPressed: () async {
              final ids = await _life.openPending();
              if (context.mounted && ids.isNotEmpty) showGiftSheet(context, ids: ids, welcome: false, name: widget.name);
            },
            style: FilledButton.styleFrom(backgroundColor: _gold, foregroundColor: Colors.white, minimumSize: const Size.fromHeight(46), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
            icon: const Text('🎁'),
            label: Text(s.t('g_new'), style: const TextStyle(fontWeight: FontWeight.w800)),
          ),
        ],
        const SizedBox(height: 22),
        Text(s.t('j_moments'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
        const SizedBox(height: 10),
        for (final e in entries)
          Builder(builder: (_) {
            final (title, icon) = _describe(s, e.key);
            final date = e.value.isEmpty ? s.t('j_old') : loc.formatMediumDate(DateTime.parse(e.value));
            return Container(
              margin: const EdgeInsets.only(bottom: 8),
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: cs.surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5))),
              child: Row(children: [
                Container(
                  width: 40,
                  height: 40,
                  decoration: BoxDecoration(color: _gold.withValues(alpha: 0.2), shape: BoxShape.circle),
                  child: Icon(icon, color: _terra, size: 21),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                    Text(date, style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
                  ]),
                ),
              ]),
            );
          }),
        const SizedBox(height: 18),
        Row(children: [
          Text(s.t('j_gifts'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
          const SizedBox(width: 8),
          if (_life.gifts.isNotEmpty) Text('${_life.gifts.length}', style: TextStyle(color: cs.onSurfaceVariant)),
        ]),
        const SizedBox(height: 10),
        if (_life.gifts.isEmpty)
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(color: cs.surfaceContainerHighest.withValues(alpha: 0.4), borderRadius: BorderRadius.circular(18)),
            child: Text(s.t('j_empty', name: widget.name), style: TextStyle(height: 1.5, color: cs.onSurfaceVariant)),
          )
        else
          for (final g in _life.gifts)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: InkWell(
                borderRadius: BorderRadius.circular(22),
                onTap: () => showGiftSheet(context, ids: [g.id], welcome: false, name: widget.name),
                child: IgnorePointer(child: BushraGiftCard(id: g.id, compact: true)),
              ),
            ),
      ]),
    );
  }
}

