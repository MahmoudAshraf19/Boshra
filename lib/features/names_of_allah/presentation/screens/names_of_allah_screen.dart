import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:boshra/core/utils/app_locale_utils.dart';
import 'package:boshra/features/quran/data/quran_i18n.dart';
import 'package:boshra/l10n/app_localizations.dart';
import '../../data/names_data.dart';
import '../../data/names_store.dart';

enum _Filter { all, memorized, remaining }

/// 99 Names of Allah as cards: meaning, a short reflection, a symbol, and a "name of the day" to memorize.
class NamesOfAllahScreen extends StatefulWidget {
  const NamesOfAllahScreen({super.key});

  @override
  State<NamesOfAllahScreen> createState() => _NamesOfAllahScreenState();
}

class _NamesOfAllahScreenState extends State<NamesOfAllahScreen> {
  Set<int> _mem = {};
  bool _loaded = false;
  _Filter _filter = _Filter.all;

  @override
  void initState() {
    super.initState();
    NamesStore.load().then((s) {
      if (mounted) {
        setState(() {
          _mem = s;
          _loaded = true;
        });
      }
    });
  }

  Future<void> _toggle(int i) async {
    HapticFeedback.selectionClick();
    final s = await NamesStore.toggle(i);
    if (mounted) setState(() => _mem = s);
  }

  int get _todayIndex => NamesData.all.indexOf(NamesData.today());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final names = NamesData.all;
    final visible = <int>[
      for (var i = 0; i < names.length; i++)
        if (_filter == _Filter.all || (_filter == _Filter.memorized) == _mem.contains(i)) i,
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.namesOfAllahTitle),
        actions: [
          IconButton(
            tooltip: l10n.namesTestYourself,
            icon: const Icon(Icons.quiz_outlined),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => _NamesPracticeScreen(memorized: _mem))),
          ),
        ],
      ),
      body: !_loaded
          ? const Center(child: CircularProgressIndicator())
          : CustomScrollView(
              slivers: [
                SliverToBoxAdapter(child: _todayCard(context, cs, l10n)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(18, 4, 18, 8),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l10n.namesMemorizedProgress(
                            AppLocaleUtils.formatDigits(_mem.length, lang),
                            AppLocaleUtils.formatDigits(99, lang),
                          ),
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 6),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(8),
                          child: LinearProgressIndicator(value: _mem.length / 99, minHeight: 8),
                        ),
                        const SizedBox(height: 12),
                        Wrap(
                          spacing: 8,
                          children: [
                            for (final f in _Filter.values)
                              ChoiceChip(
                                label: Text(switch (f) {
                                  _Filter.all => l10n.radioFilterAll,
                                  _Filter.memorized => l10n.namesFilterMemorized,
                                  _Filter.remaining => l10n.namesFilterRemaining,
                                }),
                                selected: _filter == f,
                                onSelected: (_) => setState(() => _filter = f),
                              ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(18, 4, 18, 28),
                  sliver: SliverGrid(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      mainAxisSpacing: 10,
                      crossAxisSpacing: 10,
                      childAspectRatio: 0.95,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (c, k) => _tile(c, cs, visible[k]),
                      childCount: visible.length,
                    ),
                  ),
                ),
              ],
            ),
    );
  }

  Widget _todayCard(BuildContext context, ColorScheme cs, AppLocalizations l10n) {
    final i = _todayIndex;
    final n = NamesData.all[i];
    final done = _mem.contains(i);
    return Container(
      margin: const EdgeInsets.fromLTRB(18, 8, 18, 14),
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [cs.primary, cs.primary.withValues(alpha: 0.65)],
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          Text(l10n.nameOfTheDayTitle,
              style: TextStyle(color: cs.onPrimary.withValues(alpha: 0.85), fontWeight: FontWeight.w600)),
          const SizedBox(height: 6),
          Text(n.emoji, style: const TextStyle(fontSize: 48)),
          Text(n.ar, style: TextStyle(color: cs.onPrimary, fontSize: 32, fontWeight: FontWeight.bold)),
          if (!context.isAr) Text(n.tr, style: TextStyle(color: cs.onPrimary.withValues(alpha: 0.9), fontSize: 16)),
          const SizedBox(height: 8),
          Text(context.qt(n.mAr, n.mEn),
              textAlign: TextAlign.center, style: TextStyle(color: cs.onPrimary, fontSize: 15, height: 1.5)),
          const SizedBox(height: 12),
          FilledButton.tonalIcon(
            onPressed: () => _toggle(i),
            icon: Icon(done ? Icons.check_circle_rounded : Icons.bookmark_add_outlined),
            label: Text(done ? l10n.namesMemorizedCheck : l10n.namesMarkMemorized),
          ),
          TextButton(
            onPressed: () => _openSheet(context, i),
            child: Text(l10n.namesLearnMore, style: TextStyle(color: cs.onPrimary)),
          ),
        ],
      ),
    );
  }

  Widget _tile(BuildContext context, ColorScheme cs, int i) {
    final n = NamesData.all[i];
    final done = _mem.contains(i);
    return InkWell(
      borderRadius: BorderRadius.circular(18),
      onTap: () => _openSheet(context, i),
      child: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: done ? cs.primary.withValues(alpha: 0.14) : cs.surfaceContainerHighest.withValues(alpha: 0.45),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: done ? cs.primary : Colors.transparent, width: 1.5),
        ),
        child: Stack(
          children: [
            Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(n.emoji, style: const TextStyle(fontSize: 28)),
                  const SizedBox(height: 4),
                  Text(n.ar,
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold)),
                  if (!context.isAr)
                    Text(n.tr, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 10, color: cs.onSurfaceVariant)),
                ],
              ),
            ),
            if (done) Positioned(top: 0, right: 0, child: Icon(Icons.check_circle_rounded, size: 16, color: cs.primary)),
            Positioned(top: 0, left: 2, child: Text('${i + 1}', style: TextStyle(fontSize: 9, color: cs.onSurfaceVariant))),
          ],
        ),
      ),
    );
  }

  void _openSheet(BuildContext context, int i) {
    final n = NamesData.all[i];
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheet) {
          final done = _mem.contains(i);
          final cs = Theme.of(ctx).colorScheme;
          return Padding(
            padding: const EdgeInsets.fromLTRB(24, 0, 24, 28),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(n.emoji, style: const TextStyle(fontSize: 60)),
                Text(n.ar, style: const TextStyle(fontSize: 34, fontWeight: FontWeight.bold)),
                Text(n.tr, style: TextStyle(color: cs.onSurfaceVariant)),
                const SizedBox(height: 14),
                Text(context.qt(n.mAr, n.mEn), textAlign: TextAlign.center, style: const TextStyle(fontSize: 17, height: 1.6)),
                const SizedBox(height: 14),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.1), borderRadius: BorderRadius.circular(16)),
                  child: Text('💭 ${context.qt(n.tAr, n.tEn)}', style: const TextStyle(fontSize: 15, height: 1.6)),
                ),
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    onPressed: () async {
                      await _toggle(i);
                      setSheet(() {});
                    },
                    icon: Icon(done ? Icons.check_circle_rounded : Icons.bookmark_add_outlined),
                    label: Text(done ? AppLocalizations.of(ctx)!.namesMemorizedCheck : AppLocalizations.of(ctx)!.namesMarkMemorized),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

/// 5 quick rounds: read the meaning, pick the right name.
class _NamesPracticeScreen extends StatefulWidget {
  final Set<int> memorized;
  const _NamesPracticeScreen({required this.memorized});

  @override
  State<_NamesPracticeScreen> createState() => _NamesPracticeScreenState();
}

class _NamesPracticeScreenState extends State<_NamesPracticeScreen> {
  static const _rounds = 5;
  final _rnd = Random();
  late final List<int> _questions;
  int _round = 0, _score = 0;
  List<int> _options = [];
  int? _picked;

  @override
  void initState() {
    super.initState();
    final pool = widget.memorized.length >= 3 ? widget.memorized.toList() : List<int>.generate(99, (i) => i);
    pool.shuffle(_rnd);
    _questions = pool.take(_rounds).toList();
    _prepare();
  }

  void _prepare() {
    if (_round >= _questions.length) return;
    final correct = _questions[_round];
    final opts = <int>{correct};
    while (opts.length < 4) {
      opts.add(_rnd.nextInt(99));
    }
    _options = opts.toList()..shuffle(_rnd);
    _picked = null;
  }

  void _answer(int idx) {
    if (_picked != null) return;
    final ok = idx == _questions[_round];
    HapticFeedback.selectionClick();
    setState(() {
      _picked = idx;
      if (ok) _score++;
    });
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() {
        _round++;
        _prepare();
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final total = _questions.length;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.namesTestYourself)),
      body: _round >= total
          ? Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(_score == total ? '🌟' : '🌿', style: const TextStyle(fontSize: 64)),
                    const SizedBox(height: 10),
                    Text(
                        l10n.namesPracticeScore(
                          AppLocaleUtils.formatDigits(_score, lang),
                          AppLocaleUtils.formatDigits(total, lang),
                        ),
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 16),
                    FilledButton(onPressed: () => Navigator.pop(context), child: Text(l10n.back)),
                  ],
                ),
              ),
            )
          : Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  LinearProgressIndicator(value: _round / total, minHeight: 6),
                  const SizedBox(height: 24),
                  Text(l10n.namesPracticeQuestion, style: TextStyle(color: cs.onSurfaceVariant)),
                  const SizedBox(height: 8),
                  Text(context.qt(NamesData.all[_questions[_round]].mAr, NamesData.all[_questions[_round]].mEn),
                      style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold, height: 1.5)),
                  const SizedBox(height: 20),
                  for (final o in _options)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          backgroundColor: _picked == null
                              ? null
                              : o == _questions[_round]
                                  ? Colors.green.withValues(alpha: 0.18)
                                  : (o == _picked ? Colors.redAccent.withValues(alpha: 0.15) : null),
                        ),
                        onPressed: () => _answer(o),
                        child: Text(NamesData.all[o].ar, style: const TextStyle(fontSize: 20)),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}
