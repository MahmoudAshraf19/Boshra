import 'dart:async';
import 'package:flutter/material.dart';
import '../../../quran/data/playback/reader_playback.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../../quran/data/quran_pages.dart';
import '../../data/hifz_messages.dart';
import '../../data/hifz_models.dart';
import '../../data/hifz_srs.dart';
import '../../data/hifz_store.dart';
import '../../data/hifz_text.dart';
import '../widgets/hifz_flow.dart';
import '../widgets/hifz_widgets.dart';

class _Card {
  final HifzItem item;
  final bool relearn; // a forgotten portion shown once more — no new grade, just practice
  const _Card(this.item, {this.relearn = false});
}

/// Spaced-repetition review: recall from memory first, reveal, then grade honestly.
class HifzReviewScreen extends StatefulWidget {
  /// Review exactly these portions (e.g. "weak ones"); null = what is due today.
  final List<HifzItem>? items;
  const HifzReviewScreen({super.key, this.items});

  @override
  State<HifzReviewScreen> createState() => _HifzReviewScreenState();
}

class _HifzReviewScreenState extends State<HifzReviewScreen> {
  final _store = HifzStore.instance;
  final _watch = Stopwatch();
  final List<_Card> _queue = [];
  final Map<String, int> _requeued = {};
  final List<int> _grades = [];
  int _index = 0;
  bool _revealed = false;
  bool _finished = false;
  bool _counted = false;
  bool _ready = false;
  bool _played = false; // we started audio → we stop it
  String _feedback = '';

  @override
  void initState() {
    super.initState();
    _watch.start();
    _init();
  }

  Future<void> _init() async {
    await _store.load();
    final src = widget.items ?? _store.dueItems().take(_store.settings.reviewPerSession).toList();
    _queue
      ..clear()
      ..addAll(src.map((e) => _Card(e)));
    if (mounted) setState(() => _ready = true);
  }

  @override
  void dispose() {
    if (!_counted && _grades.isNotEmpty) {
      // left in the middle: keep the time and what was graded so far
      _store.addSeconds(_watch.elapsed.inSeconds);
      unawaited(_store.flush());
      hifzReschedule();
    }
    if (_played) ReaderPlayback.instance.stop();
    super.dispose();
  }

  _Card? get _card => _index < _queue.length ? _queue[_index] : null;

  Future<void> _grade(int g) async {
    final c = _card;
    if (c == null) return;
    final ar = context.isAr;
    if (c.relearn) {
      setState(() {
        _feedback = '';
        _next();
      });
      return;
    }
    await _store.grade(c.item, g);
    _grades.add(g);
    if (g == HifzGrade.again && (_requeued[c.item.id] ?? 0) < 1) {
      _requeued[c.item.id] = 1;
      _queue.add(_Card(c.item, relearn: true));
    }
    if (!mounted) return;
    setState(() {
      _feedback = HifzMessages.afterGrade(g, ar, _index + _grades.length);
      _next();
    });
  }

  void _next() {
    if (_played) {
      ReaderPlayback.instance.stop();
      _played = false;
    }
    _revealed = false;
    _index++;
    if (_index >= _queue.length) {
      _finished = true;
      _watch.stop();
      _counted = true;
      unawaited(hifzFinishSession(context, seconds: _watch.elapsed.inSeconds));
    }
  }

  Future<void> _play(HifzItem it) async {
    final rp = ReaderPlayback.instance;
    try {
      if (rp.playing.value) {
        await rp.stop();
      } else {
        _played = true;
        await rp.playFrom(it.surah, it.from, arabic: context.isAr);
      }
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.qt('تعذّر تشغيل الصوت', 'Could not play audio'))));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(context.qt('المراجعة', 'Review')),
        centerTitle: true,
      ),
      body: !_ready
          ? const Center(child: CircularProgressIndicator())
          : (_queue.isEmpty ? _empty(context) : (_finished ? _summary(context) : _cardView(context))),
    );
  }

  Widget _empty(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Icon(Icons.verified_rounded, size: 72, color: hifzGreen),
          const SizedBox(height: 14),
          Text(context.qt('لا مراجعات اليوم 🎉', 'Nothing to review today 🎉'),
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          Text(
              context.qt('محفوظك في أمان. يمكنك حفظ مقطع جديد أو إجراء اختبار.', 'Your memorisation is safe. Learn something new or take an exam.'),
              textAlign: TextAlign.center,
              style: TextStyle(color: cs.onSurfaceVariant)),
          const SizedBox(height: 20),
          FilledButton(onPressed: () => Navigator.pop(context), child: Text(context.qt('رجوع', 'Back'))),
        ]),
      ),
    );
  }

  Widget _cardView(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final c = _card!;
    final it = c.item;
    final done = _index.clamp(0, _queue.length);
    final words = HifzText.ayahWords(it.surah, it.from);
    final hint = words.take(3).join(' ');
    final now = DateTime.now();
    final strength = it.strength(now);

    return Column(children: [
      LinearProgressIndicator(value: _queue.isEmpty ? 0 : done / _queue.length, minHeight: 4),
      Expanded(
        child: ListView(padding: const EdgeInsets.fromLTRB(20, 16, 20, 20), children: [
          if (_feedback.isNotEmpty)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Text(_feedback, textAlign: TextAlign.center, style: TextStyle(color: cs.primary, fontWeight: FontWeight.w600)),
            ),
          Row(children: [
            Text('${qNum(done + 1, ar)} / ${qNum(_queue.length, ar)}', style: TextStyle(color: cs.onSurfaceVariant)),
            const Spacer(),
            if (c.relearn)
              Chip(label: Text(context.qt('إعادة', 'Practice again')), visualDensity: VisualDensity.compact)
            else
              Chip(
                avatar: Icon(Icons.speed_rounded, size: 16, color: hifzStrengthColor(strength)),
                label: Text(hifzStrengthLabel(strength, ar)),
                visualDensity: VisualDensity.compact,
              ),
          ]),
          const SizedBox(height: 6),
          HifzCard(
            padding: const EdgeInsets.all(20),
            child: Column(children: [
              Text(hifzSurahName(it.surah, ar), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
              const SizedBox(height: 4),
              Text(
                  '${context.qt('الآيات', 'Ayahs')} ${qNum(it.from, ar)}–${qNum(it.to, ar)}  ·  ${context.qt('صفحة', 'page')} ${qNum(QuranPages.pageOf(it.surah, it.from), ar)}',
                  style: TextStyle(color: cs.onSurfaceVariant)),
              const SizedBox(height: 14),
              if (!_revealed) ...[
                Text(context.qt('اقرأ المقطع كاملًا من حفظك ثم اضغط «أظهر»', 'Recite the whole portion from memory, then tap “Show”'),
                    textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant)),
                if (_store.settings.hint) ...[
                  const SizedBox(height: 14),
                  Text(context.qt('تلميح', 'Hint'), style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
                  HifzQuranText.text('$hint …', fontSize: 26),
                ],
              ] else
                for (var a = it.from; a <= it.to; a++)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 2),
                    child: HifzQuranText(words: HifzText.ayahWords(it.surah, a), fontSize: 26, numberAfter: a),
                  ),
            ]),
          ),
          const SizedBox(height: 12),
          Center(
            child: ValueListenableBuilder<bool>(
              valueListenable: ReaderPlayback.instance.playing,
              builder: (_, playing, __) => TextButton.icon(
                icon: Icon(playing ? Icons.stop_circle_rounded : Icons.headphones_rounded),
                label: Text(playing ? context.qt('إيقاف', 'Stop') : context.qt('استمع للتلاوة', 'Listen')),
                onPressed: () => _play(it),
              ),
            ),
          ),
        ]),
      ),
      SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
          child: !_revealed
              ? SizedBox(
                  width: double.infinity,
                  height: 54,
                  child: FilledButton.icon(
                    icon: const Icon(Icons.visibility_rounded),
                    label: Text(context.qt('أظهر', 'Show'), style: const TextStyle(fontSize: 16)),
                    onPressed: () => setState(() => _revealed = true),
                  ),
                )
              : (c.relearn ? _relearnButton(context) : _gradeButtons(context, it)),
        ),
      ),
    ]);
  }

  Widget _relearnButton(BuildContext context) => SizedBox(
        width: double.infinity,
        height: 54,
        child: FilledButton.icon(
          icon: const Icon(Icons.check_rounded),
          label: Text(context.qt('كرّرتها، التالي', 'Repeated it — next'), style: const TextStyle(fontSize: 16)),
          onPressed: () => _grade(HifzGrade.good),
        ),
      );

  Widget _gradeButtons(BuildContext context, HifzItem it) {
    final ar = context.isAr;
    final now = DateTime.now();
    final max = _store.settings.maxInterval;
    Widget btn(int g, String label, Color color) {
      final days = HifzSrs.next(it, g, now: now, maxInterval: max).interval;
      return Expanded(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 3),
          child: FilledButton(
            style: FilledButton.styleFrom(
              backgroundColor: color,
              foregroundColor: Colors.white,
              padding: const EdgeInsets.symmetric(vertical: 10),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
            ),
            onPressed: () => _grade(g),
            child: Column(mainAxisSize: MainAxisSize.min, children: [
              Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
              const SizedBox(height: 2),
              Text(HifzSrs.label(days, ar), style: const TextStyle(fontSize: 11)),
            ]),
          ),
        ),
      );
    }

    return Column(mainAxisSize: MainAxisSize.min, children: [
      Text(context.qt('كيف كان تذكّرك؟', 'How well did you recall it?'),
          style: TextStyle(fontSize: 13, color: Theme.of(context).colorScheme.onSurfaceVariant)),
      const SizedBox(height: 8),
      Row(children: [
        btn(HifzGrade.again, context.qt('نسيت', 'Forgot'), const Color(0xFFC0563B)),
        btn(HifzGrade.hard, context.qt('بصعوبة', 'Hard'), const Color(0xFFD08A2E)),
        btn(HifzGrade.good, context.qt('جيد', 'Good'), const Color(0xFF4F772D)),
        btn(HifzGrade.easy, context.qt('ممتاز', 'Easy'), const Color(0xFF2E6F8E)),
      ]),
    ]);
  }

  Widget _summary(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final n = _grades.length;
    final good = _grades.where((g) => g >= HifzGrade.good).length;
    final hard = _grades.where((g) => g == HifzGrade.hard).length;
    final forgot = _grades.where((g) => g == HifzGrade.again).length;
    final acc = n == 0 ? 0.0 : (good + hard * 0.5) / n;
    final left = _store.dueCount();
    return ListView(padding: const EdgeInsets.all(24), children: [
      const SizedBox(height: 8),
      Center(child: HifzRing(value: acc, size: 150, stroke: 12, color: hifzStrengthColor(acc), child: Text(hifzPercent(acc, ar), style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold)))),
      const SizedBox(height: 16),
      Text(HifzMessages.sessionSummary(acc, ar), textAlign: TextAlign.center, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 18),
      Row(children: [
        Expanded(child: HifzStat(Icons.check_circle_rounded, hifzGreen, qNum(good, ar), context.qt('متقنة', 'Solid'))),
        const SizedBox(width: 8),
        Expanded(child: HifzStat(Icons.timelapse_rounded, hifzGold, qNum(hard, ar), context.qt('بصعوبة', 'Hard'))),
        const SizedBox(width: 8),
        Expanded(child: HifzStat(Icons.refresh_rounded, const Color(0xFFC0563B), qNum(forgot, ar), context.qt('نسيت', 'Forgot'))),
      ]),
      const SizedBox(height: 10),
      Row(children: [
        Expanded(child: HifzStat(Icons.local_fire_department_rounded, Colors.deepOrange, qNum(_store.streak, ar), context.qt('أيام متتالية', 'Day streak'))),
        const SizedBox(width: 8),
        Expanded(child: HifzStat(Icons.timer_rounded, cs.primary, hifzMinutes(_watch.elapsed.inSeconds, ar), context.qt('وقت الجلسة', 'Session time'))),
      ]),
      const SizedBox(height: 20),
      if (left > 0 && widget.items == null) ...[
        FilledButton.icon(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          icon: const Icon(Icons.play_arrow_rounded),
          label: Text(context.qt('تبقّى ${qNum(left, true)} — تابع المراجعة', '$left left — keep going')),
          onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HifzReviewScreen())),
        ),
        const SizedBox(height: 8),
      ],
      OutlinedButton(
        style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
        onPressed: () => Navigator.pop(context),
        child: Text(context.qt('تم', 'Done')),
      ),
    ]);
  }
}
