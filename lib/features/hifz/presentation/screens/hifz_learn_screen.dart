import 'dart:async';
import 'package:flutter/material.dart';
import 'package:boshra/l10n/app_localizations.dart';
import '../../../quran/data/playback/reader_playback.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../../quran/data/quran_meta.dart';
import '../../data/hifz_store.dart';
import '../../data/hifz_text.dart';
import '../widgets/hifz_flow.dart';
import '../widgets/hifz_widgets.dart';

enum _Kind { listen, read, recall, chain }

class _Step {
  final _Kind kind;
  final int ayah; // the ayah this step is about
  final int level; // recall: 1..4 (how much is hidden)
  final int upTo; // chain: recite from..upTo
  const _Step(this.kind, this.ayah, {this.level = 0, this.upTo = 0});
}

/// Learning a new portion: LISTEN → READ → RECALL with fewer and fewer hints → CHAIN the ayahs
/// together. Finishing registers the portion in the review system (first review tomorrow).
class HifzLearnScreen extends StatefulWidget {
  final int? surah;
  final int? from;
  final int? to;
  const HifzLearnScreen({super.key, this.surah, this.from, this.to});

  @override
  State<HifzLearnScreen> createState() => _HifzLearnScreenState();
}

class _HifzLearnScreenState extends State<HifzLearnScreen> {
  final _store = HifzStore.instance;
  final _watch = Stopwatch();

  // picker
  int _surah = 114;
  int _from = 1;
  int _to = 1;

  // learning
  bool _learning = false;
  bool _saved = false;
  bool _saveFailed = false;
  bool _ready = false;
  List<_Step> _steps = [];
  int _i = 0;
  bool _peek = false;
  int _reads = 0;
  bool _heard = false;
  int? _prevRepeat;
  bool _audioUsed = false;

  @override
  void initState() {
    super.initState();
    _init();
  }

  Future<void> _init() async {
    await _store.load();
    final sug = _store.nextPortion();
    if (widget.surah != null) {
      _surah = widget.surah!;
      _from = (widget.from ?? 1).clamp(1, QuranMeta.ayahCount(_surah));
      _to = (widget.to ?? _from).clamp(_from, QuranMeta.ayahCount(_surah));
    } else if (sug != null) {
      _surah = sug.surah;
      _from = sug.from;
      _to = sug.to;
    }
    if (mounted) setState(() => _ready = true);
    if (widget.surah != null && widget.from != null && widget.to != null && !_store.overlaps(_surah, _from, _to)) {
      _start();
    }
  }

  @override
  void dispose() {
    if (_audioUsed) {
      ReaderPlayback.instance.stop();
      final p = _prevRepeat;
      if (p != null) ReaderPlayback.instance.setRepeatEach(p);
    }
    if (_learning && !_saved) {
      _store.addSeconds(_watch.elapsed.inSeconds);
      unawaited(_store.flush());
    }
    super.dispose();
  }

  // ───────────────────────────── steps ─────────────────────────────

  List<_Step> _build() {
    final out = <_Step>[];
    final n = _to - _from + 1;
    for (var a = _from; a <= _to; a++) {
      out.add(_Step(_Kind.listen, a));
      out.add(_Step(_Kind.read, a));
      for (var l = 1; l <= 4; l++) {
        out.add(_Step(_Kind.recall, a, level: l));
      }
      final k = a - _from + 1;
      if (n > 1 && k >= 2 && (k.isEven || a == _to)) {
        out.add(_Step(_Kind.chain, a, upTo: a));
      }
    }
    if (n > 1 && (out.isEmpty || out.last.kind != _Kind.chain)) out.add(_Step(_Kind.chain, _to, upTo: _to));
    return out;
  }

  void _start() {
    if (_store.overlaps(_surah, _from, _to)) return;
    _steps = _build();
    _i = 0;
    _resetStep();
    _watch
      ..reset()
      ..start();
    setState(() => _learning = true);
  }

  void _resetStep() {
    _peek = false;
    _reads = 0;
    _heard = false;
  }

  Future<void> _advance() async {
    if (_audioUsed) await ReaderPlayback.instance.stop();
    if (_i + 1 >= _steps.length) {
      await _finish();
      return;
    }
    setState(() {
      _i++;
      _resetStep();
    });
  }

  void _skipToTest() {
    final idx = _steps.lastIndexWhere((s) => s.kind == _Kind.chain);
    final target = idx >= 0 ? idx : _steps.length - 1;
    if (_audioUsed) ReaderPlayback.instance.stop();
    setState(() {
      _i = target;
      _resetStep();
    });
  }

  Future<void> _finish() async {
    _watch.stop();
    final it = await _store.addPortion(_surah, _from, _to);
    if (!mounted) return;
    setState(() {
      _saved = it != null;
      _saveFailed = it == null;
      _i = _steps.length; // summary
    });
    if (it != null) {
      await hifzFinishSession(context, seconds: _watch.elapsed.inSeconds);
    }
  }

  Future<void> _play(int ayah) async {
    final rp = ReaderPlayback.instance;
    try {
      if (rp.playing.value) {
        await rp.stop();
        return;
      }
      if (!_audioUsed) {
        _audioUsed = true;
        _prevRepeat = rp.repeatEach.value;
      }
      await rp.setRepeatEach(_store.settings.repeatListen);
      await rp.playSingle(_surah, ayah, arabic: context.isAr);
      if (mounted) setState(() => _heard = true);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(AppLocalizations.of(context)!.hifzAudioConnError)));
        setState(() => _heard = true); // never block the user because of the network
      }
    }
  }

  // ───────────────────────────── build ─────────────────────────────

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.hifzLearnTitle), centerTitle: true),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : (!_learning ? _picker(context) : (_i >= _steps.length ? _done(context) : _stepView(context))),
    );
  }

  // ───────────────────────────── picker ─────────────────────────────

  Widget _picker(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final cnt = QuranMeta.ayahCount(_surah);
    final overlap = _store.overlaps(_surah, _from, _to);
    final sug = _store.nextPortion();
    final st = _store.goalStatus();

    Widget tile(IconData icon, String label, String value, VoidCallback onTap) => Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(16),
            onTap: onTap,
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(color: cs.primary.withValues(alpha: 0.08), borderRadius: BorderRadius.circular(16)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Icon(icon, color: cs.primary, size: 20),
                const SizedBox(height: 6),
                Text(label, style: TextStyle(fontSize: 11, color: cs.onSurfaceVariant)),
                Text(value, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ]),
            ),
          ),
        );

    return ListView(padding: const EdgeInsets.all(20), children: [
      Icon(Icons.psychology_rounded, size: 52, color: cs.primary),
      const SizedBox(height: 8),
      Text(l10n.hifzWhatToMemorise,
          textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 4),
      Text(l10n.hifzLearnIntro,
          textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant)),
      const SizedBox(height: 18),
      if (sug != null)
        HifzCard(
          color: hifzGold.withValues(alpha: 0.14),
          onTap: () => setState(() {
            _surah = sug.surah;
            _from = sug.from;
            _to = sug.to;
          }),
          child: Row(children: [
            const Icon(Icons.lightbulb_rounded, color: hifzGold),
            const SizedBox(width: 10),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(l10n.hifzSuggestedToday, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text('${hifzRangeLabel(sug.surah, sug.from, sug.to, ar)}${st != null ? '  ·  ${l10n.hifzGoalShortLabel}: ${hifzAyahsLabel(st.perDay, ar)}/${l10n.hifzDayUnit}' : ''}',
                    style: TextStyle(fontSize: 13, color: cs.onSurfaceVariant)),
              ]),
            ),
          ]),
        ),
      const SizedBox(height: 14),
      Row(children: [
        tile(Icons.menu_book_rounded, l10n.searchSurahLabel, hifzSurahName(_surah, ar), () async {
          final s = await showHifzSurahPicker(context, selected: _surah);
          if (s != null) {
            setState(() {
              _surah = s;
              _from = 1;
              _to = 1;
            });
          }
        }),
      ]),
      const SizedBox(height: 10),
      Row(children: [
        tile(Icons.first_page_rounded, l10n.hifzFromAyah, qNum(_from, ar), () async {
          final v = await showHifzAyahPicker(context, cnt, selected: _from);
          if (v != null) setState(() {
            _from = v;
            if (_to < v) _to = v;
          });
        }),
        const SizedBox(width: 10),
        tile(Icons.last_page_rounded, l10n.hifzToAyah, qNum(_to, ar), () async {
          final v = await showHifzAyahPicker(context, cnt, selected: _to);
          if (v != null) setState(() {
            _to = v;
            if (_from > v) _from = v;
          });
        }),
      ]),
      const SizedBox(height: 12),
      Center(child: Text(hifzAyahsLabel(_to - _from + 1, ar), style: TextStyle(color: cs.onSurfaceVariant))),
      if (_to - _from + 1 > 15)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(l10n.hifzLongPortionWarn,
              textAlign: TextAlign.center, style: const TextStyle(color: Color(0xFFD08A2E), fontSize: 13)),
        ),
      if (overlap)
        Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(l10n.hifzOverlapWarn,
              textAlign: TextAlign.center, style: TextStyle(color: cs.error, fontSize: 13)),
        ),
      const SizedBox(height: 18),
      FilledButton.icon(
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
        icon: const Icon(Icons.play_arrow_rounded),
        label: Text(l10n.hifzStartMemorising, style: const TextStyle(fontSize: 16)),
        onPressed: overlap || (_to - _from + 1) > 40 ? null : _start,
      ),
    ]);
  }

  // ───────────────────────────── a learning step ─────────────────────────────

  Widget _stepView(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final s = _steps[_i];
    final words = HifzText.ayahWords(_surah, s.ayah);

    String title;
    String hint;
    switch (s.kind) {
      case _Kind.listen:
        title = l10n.hifzStep1Listen;
        hint = l10n.hifzStep1Hint(qNum(_store.settings.repeatListen, ar));
        break;
      case _Kind.read:
        title = l10n.hifzStep2Read;
        hint = l10n.hifzStep2Hint;
        break;
      case _Kind.recall:
        title = l10n.hifzStep3Recall(qNum(s.level, ar));
        hint = s.level == 4
            ? l10n.hifzStep3FullHidden
            : l10n.hifzStep3PartialHidden;
        break;
      case _Kind.chain:
        title = l10n.hifzStep4Chain;
        hint = l10n.hifzStep4Hint(qNum(_from, ar), qNum(s.upTo, ar));
        break;
    }

    Widget body;
    if (s.kind == _Kind.chain) {
      body = Column(children: [
        for (var a = _from; a <= s.upTo; a++)
          HifzQuranText(
            words: HifzText.ayahWords(_surah, a),
            hidden: _peek ? const {} : {for (var k = 0; k < HifzText.ayahWords(_surah, a).length; k++) k},
            fontSize: 24,
            numberAfter: a,
          ),
      ]);
    } else if (s.kind == _Kind.recall) {
      final hidden = _peek ? <int>{} : HifzText.hiddenAt(words.length, s.level, _surah * 1000 + s.ayah);
      body = HifzQuranText(words: words, hidden: hidden, fontSize: 28);
    } else {
      body = HifzQuranText(words: words, fontSize: 28);
    }

    final total = _steps.length;
    return Column(children: [
      LinearProgressIndicator(value: _i / total, minHeight: 4),
      Expanded(
        child: ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 20), children: [
          Row(children: [
            Chip(label: Text(hifzRangeLabel(_surah, s.ayah, s.ayah, ar)), visualDensity: VisualDensity.compact),
            const Spacer(),
            TextButton(onPressed: _skipToTest, child: Text(l10n.hifzKnowItTestMe)),
          ]),
          const SizedBox(height: 6),
          Text(title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(hint, style: TextStyle(color: cs.onSurfaceVariant)),
          const SizedBox(height: 14),
          HifzCard(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 22), child: body),
          const SizedBox(height: 14),
          ..._controls(context, s),
        ]),
      ),
    ]);
  }

  List<Widget> _controls(BuildContext context, _Step s) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    switch (s.kind) {
      case _Kind.listen:
        return [
          ValueListenableBuilder<bool>(
            valueListenable: ReaderPlayback.instance.playing,
            builder: (_, playing, __) => OutlinedButton.icon(
              style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              icon: Icon(playing ? Icons.stop_circle_rounded : Icons.play_circle_fill_rounded),
              label: Text(playing ? l10n.stopAction : l10n.hifzPlayBtn),
              onPressed: () => _play(s.ayah),
            ),
          ),
          const SizedBox(height: 10),
          _primary(l10n.hifzIListenedNext, _advance, enabled: _heard),
          if (!_heard)
            TextButton(onPressed: () => setState(() => _heard = true), child: Text(l10n.hifzSkipAudio)),
        ];
      case _Kind.read:
        return [
          _primary(
            _reads < 3
                ? l10n.hifzIReadItCount(qNum(_reads, ar))
                : l10n.hifzGreatNext,
            () async {
              if (_reads < 3) {
                setState(() => _reads++);
              } else {
                await _advance();
              }
            },
          ),
        ];
      case _Kind.recall:
      case _Kind.chain:
        if (!_peek) {
          return [_primary(l10n.hifzCheckBtn, () async => setState(() => _peek = true), icon: Icons.visibility_rounded)];
        }
        return [
          Row(children: [
            Expanded(
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(52)),
                icon: const Icon(Icons.refresh_rounded),
                label: Text(l10n.hifzTryAgainBtn),
                onPressed: () => setState(() => _peek = false),
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: FilledButton.icon(
                style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52), backgroundColor: hifzGreen),
                icon: const Icon(Icons.check_rounded),
                label: Text(l10n.hifzGotItBtn),
                onPressed: _advance,
              ),
            ),
          ]),
        ];
    }
  }

  Widget _primary(String label, Future<void> Function() onTap, {bool enabled = true, IconData? icon}) {
    return SizedBox(
      width: double.infinity,
      height: 54,
      child: FilledButton.icon(
        icon: Icon(icon ?? Icons.arrow_forward_rounded),
        label: Text(label, style: const TextStyle(fontSize: 16)),
        onPressed: enabled ? () => onTap() : null,
      ),
    );
  }

  // ───────────────────────────── done ─────────────────────────────

  Widget _done(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    if (_saveFailed) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Icon(Icons.error_outline_rounded, size: 60, color: cs.error),
            const SizedBox(height: 12),
            Text(l10n.hifzOverlapSaveErr, textAlign: TextAlign.center),
            const SizedBox(height: 16),
            FilledButton(onPressed: () => Navigator.pop(context), child: Text(l10n.back)),
          ]),
        ),
      );
    }
    final sug = _store.nextPortion();
    final st = _store.goalStatus();
    final todayNew = _store.today.newAyahs;
    return ListView(padding: const EdgeInsets.all(24), children: [
      const SizedBox(height: 10),
      const Icon(Icons.celebration_rounded, size: 72, color: hifzGold),
      const SizedBox(height: 12),
      Text(l10n.hifzMemorisedDoneTitle,
          textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      Text(hifzRangeLabel(_surah, _from, _to, ar), textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 16)),
      const SizedBox(height: 16),
      HifzCard(
        child: Column(children: [
          Row(children: [
            const Icon(Icons.event_repeat_rounded, color: hifzGreen),
            const SizedBox(width: 10),
            Expanded(
              child: Text(l10n.hifzSrsReminderInfo),
            ),
          ]),
          if (st != null) ...[
            const Divider(height: 22),
            Row(children: [
              const Icon(Icons.flag_rounded, color: hifzGold),
              const SizedBox(width: 10),
              Expanded(
                child: Text(l10n.hifzTodayGoalDoneLine(hifzAyahsLabel(todayNew, ar), hifzPercent(st.progress, ar))),
              ),
            ]),
          ],
        ]),
      ),
      const SizedBox(height: 18),
      if (sug != null)
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          icon: const Icon(Icons.add_rounded),
          label: Text(l10n.hifzLearnNextPortion),
          onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HifzLearnScreen())),
        ),
      const SizedBox(height: 8),
      OutlinedButton(
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
        onPressed: () => Navigator.pop(context),
        child: Text(l10n.doneAction),
      ),
    ]);
  }
}
