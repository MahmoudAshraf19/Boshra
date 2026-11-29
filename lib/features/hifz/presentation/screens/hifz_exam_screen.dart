import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../quran/data/playback/reader_playback.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../../quran/data/quran_meta.dart';
import '../../data/hifz_messages.dart';
import '../../data/hifz_models.dart';
import '../../data/hifz_quiz.dart';
import '../../data/hifz_store.dart';
import '../../data/hifz_text.dart';
import '../widgets/hifz_flow.dart';
import '../widgets/hifz_widgets.dart';
import 'hifz_review_screen.dart';

enum _Phase { setup, loading, quiz, oral, result }

enum _Scope { mine, weak, surah, juz }

class _Wrong {
  final HifzQuestion q;
  const _Wrong(this.q);
}

class _OralRec {
  final int global;
  final int points; // 10 / 7 / 4 / 0
  const _OralRec(this.global, this.points);
}

/// Exams: a question quiz (hard, look-alike distractors) and an oral exam for a teacher/parent
/// who listens while the student recites (score out of 100, like a real ijaza test).
class HifzExamScreen extends StatefulWidget {
  final bool oral;
  const HifzExamScreen({super.key, this.oral = false});

  @override
  State<HifzExamScreen> createState() => _HifzExamScreenState();
}

class _HifzExamScreenState extends State<HifzExamScreen> {
  final _store = HifzStore.instance;
  final _watch = Stopwatch();

  _Phase _phase = _Phase.setup;
  late bool _oral = widget.oral;

  // setup
  _Scope _scope = _Scope.mine;
  int _surah = 78;
  int _juz = 30;
  int _count = 10;
  int _oralAyahs = 3;
  bool _timed = false;
  final Set<HifzQType> _types = {
    HifzQType.nextAyah,
    HifzQType.completeEnding,
    HifzQType.missingWord,
    HifzQType.wordOrder,
    HifzQType.whichSurah,
  };
  String _error = '';

  // quiz
  List<HifzQuestion> _qs = [];
  int _qi = 0;
  int _score = 0;
  int? _chosen;
  bool _answered = false;
  final List<int> _picked = [];
  final List<_Wrong> _wrong = [];
  Timer? _timer;
  int _left = 30;
  bool _audioUsed = false;

  // oral
  List<int> _prompts = [];
  int _oi = 0;
  bool _shown = false;
  final List<_OralRec> _oralRecs = [];

  String _scopeLabel = '';
  HifzExamResult? _result;

  @override
  void initState() {
    super.initState();
    _store.load().then((_) {
      if (!mounted) return;
      setState(() {
        if (_store.itemCount == 0) _scope = _Scope.surah;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    if (_audioUsed) ReaderPlayback.instance.stop();
    super.dispose();
  }

  // ───────────────────────────── setup helpers ─────────────────────────────

  List<int> _pool(bool ar) {
    switch (_scope) {
      case _Scope.mine:
        _scopeLabel = ar ? 'محفوظاتي' : 'My memorisation';
        return [for (var g = 1; g <= QuranMeta.totalAyahs; g++) if (_store.isMemorizedGlobal(g)) g];
      case _Scope.weak:
        _scopeLabel = ar ? 'الأضعف عندي' : 'My weakest';
        return [
          for (final it in _store.weakest(6))
            for (var g = it.firstGlobal; g <= it.lastGlobal; g++) g
        ];
      case _Scope.surah:
        _scopeLabel = hifzSurahName(_surah, ar);
        final f = QuranMeta.globalAyah(_surah, 1);
        return [for (var i = 0; i < QuranMeta.ayahCount(_surah); i++) f + i];
      case _Scope.juz:
        _scopeLabel = ar ? 'الجزء ${qNum(_juz, true)}' : 'Juz $_juz';
        return [for (var g = HifzStore.juzStartGlobal(_juz); g <= HifzStore.juzEndGlobal(_juz); g++) g];
    }
  }

  Future<void> _start() async {
    final ar = context.isAr;
    final pool = _pool(ar);
    if (pool.length < 6) {
      setState(() => _error = ar ? 'النطاق صغير جدًا للاختبار. احفظ المزيد أو اختر سورة/جزءًا.' : 'Too little material. Memorise more or pick a surah/juz.');
      return;
    }
    setState(() {
      _error = '';
      _phase = _Phase.loading;
    });
    await Future<void>.delayed(const Duration(milliseconds: 60));
    if (!mounted) return;
    _watch
      ..reset()
      ..start();
    _wrong.clear();
    _oralRecs.clear();
    _score = 0;
    _qi = 0;
    _oi = 0;
    _picked.clear();
    _chosen = null;
    _answered = false;
    _shown = false;

    if (_oral) {
      final rnd = math.Random();
      final starts = <int>[];
      var guard = 0;
      while (starts.length < _count && guard++ < _count * 30) {
        final g = pool[rnd.nextInt(pool.length)];
        final (s, a) = QuranMeta.fromGlobal(g);
        // need the continuation to exist (at least 1 more ayah in the same surah)
        if (a >= QuranMeta.ayahCount(s)) continue;
        if (starts.contains(g)) continue;
        starts.add(g);
      }
      if (starts.isEmpty) {
        setState(() {
          _phase = _Phase.setup;
          _error = ar ? 'تعذّر تجهيز الأسئلة لهذا النطاق.' : 'Could not prepare prompts for this range.';
        });
        return;
      }
      _prompts = starts;
      setState(() => _phase = _Phase.oral);
    } else {
      final qs = HifzQuiz.generate(pool: pool, count: _count, types: _types);
      if (qs.isEmpty) {
        setState(() {
          _phase = _Phase.setup;
          _error = ar ? 'تعذّر تجهيز الأسئلة لهذا النطاق.' : 'Could not prepare questions for this range.';
        });
        return;
      }
      _qs = qs;
      setState(() => _phase = _Phase.quiz);
      _onQuestionShown();
    }
  }

  // ───────────────────────────── quiz logic ─────────────────────────────

  void _onQuestionShown() {
    _timer?.cancel();
    final q = _qs[_qi];
    if (_timed) {
      _left = q.type == HifzQType.wordOrder ? 45 : 30;
      _timer = Timer.periodic(const Duration(seconds: 1), (t) {
        if (!mounted) return;
        if (_answered) {
          t.cancel();
          return;
        }
        setState(() => _left--);
        if (_left <= 0) {
          t.cancel();
          _submit(q.type == HifzQType.wordOrder ? false : null, choice: -1);
        }
      });
    }
    if (q.type == HifzQType.listen) _playListen(q);
  }

  Future<void> _playListen(HifzQuestion q) async {
    final rp = ReaderPlayback.instance;
    try {
      final (s, a) = QuranMeta.fromGlobal(q.global);
      _audioUsed = true;
      await rp.playSingle(s, a, arabic: true);
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.qt('تعذّر تشغيل الصوت — تأكد من الاتصال', 'Could not play audio — check your connection'))));
      }
    }
  }

  /// [orderOk] is used for word-order questions, [choice] for multiple choice.
  void _submit(bool? orderOk, {int choice = -2}) {
    if (_answered) return;
    final q = _qs[_qi];
    _timer?.cancel();
    bool ok;
    if (q.type == HifzQType.wordOrder) {
      ok = orderOk ?? false;
    } else {
      ok = choice == q.correct;
      _chosen = choice;
    }
    if (_audioUsed) ReaderPlayback.instance.stop();
    setState(() {
      _answered = true;
      if (ok) {
        _score++;
      } else {
        _wrong.add(_Wrong(q));
      }
    });
  }

  void _checkOrder() {
    final q = _qs[_qi];
    final seq = [for (final i in _picked) q.pieces[i]];
    final ok = seq.length == q.answer.length && [for (var i = 0; i < seq.length; i++) seq[i] == q.answer[i]].every((e) => e);
    _submit(ok);
  }

  void _nextQuestion() {
    if (_qi + 1 >= _qs.length) {
      _finishQuiz();
      return;
    }
    setState(() {
      _qi++;
      _chosen = null;
      _answered = false;
      _picked.clear();
    });
    _onQuestionShown();
  }

  Future<void> _finishQuiz() async {
    _timer?.cancel();
    _watch.stop();
    for (final w in _wrong) {
      _store.penalize(w.q.global);
    }
    final r = HifzExamResult(
      ms: DateTime.now().millisecondsSinceEpoch,
      kind: 'quiz',
      scope: _scopeLabel,
      total: _qs.length,
      score: _score,
      seconds: _watch.elapsed.inSeconds,
    );
    _result = r;
    _store.logExamAnswers(_qs.length, _score);
    await _store.recordExam(r);
    if (!mounted) return;
    setState(() => _phase = _Phase.result);
    await hifzFinishSession(context, seconds: r.seconds);
  }

  // ───────────────────────────── oral logic ─────────────────────────────

  void _oralGrade(int points) {
    _oralRecs.add(_OralRec(_prompts[_oi], points));
    if (_oi + 1 >= _prompts.length) {
      _finishOral();
      return;
    }
    setState(() {
      _oi++;
      _shown = false;
    });
  }

  Future<void> _finishOral() async {
    _watch.stop();
    var pts = 0;
    for (final r in _oralRecs) {
      pts += r.points;
      if (r.points <= 4) _store.penalize(r.global + 1);
    }
    final r = HifzExamResult(
      ms: DateTime.now().millisecondsSinceEpoch,
      kind: 'oral',
      scope: _scopeLabel,
      total: _oralRecs.length,
      score: pts,
      seconds: _watch.elapsed.inSeconds,
    );
    _result = r;
    _store.logExamAnswers(_oralRecs.length, _oralRecs.where((e) => e.points >= 7).length);
    await _store.recordExam(r);
    if (!mounted) return;
    setState(() => _phase = _Phase.result);
    await hifzFinishSession(context, seconds: r.seconds);
  }

  // ───────────────────────────── build ─────────────────────────────

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.qt('الاختبار', 'Exam')), centerTitle: true),
      body: switch (_phase) {
        _Phase.setup => _setup(context),
        _Phase.loading => const Center(child: CircularProgressIndicator()),
        _Phase.quiz => _quiz(context),
        _Phase.oral => _oralView(context),
        _Phase.result => _resultView(context),
      },
    );
  }

  Widget _chipRow<T>(List<(T, String)> opts, T value, ValueChanged<T> on) => Wrap(spacing: 8, runSpacing: 8, children: [
        for (final o in opts) ChoiceChip(label: Text(o.$2), selected: o.$1 == value, onSelected: (_) => on(o.$1)),
      ]);

  Widget _setup(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    return ListView(padding: const EdgeInsets.all(20), children: [
      Icon(Icons.quiz_rounded, size: 52, color: cs.primary),
      const SizedBox(height: 8),
      Text(context.qt('اختبر حفظك', 'Test your memorisation'), textAlign: TextAlign.center, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      const SizedBox(height: 16),
      SegmentedButton<bool>(
        segments: [
          ButtonSegment(value: false, icon: const Icon(Icons.checklist_rounded), label: Text(context.qt('أسئلة', 'Quiz'))),
          ButtonSegment(value: true, icon: const Icon(Icons.record_voice_over_rounded), label: Text(context.qt('شفهي (مُسمِّع)', 'Oral (examiner)'))),
        ],
        selected: {_oral},
        onSelectionChanged: (s) => setState(() {
          _oral = s.first;
          _count = 10;
        }),
      ),
      const SizedBox(height: 8),
      Text(
          _oral
              ? context.qt('للمُحفِّظ أو الوالد: يقرأ الطالب والمُمتحِن يتابع ويقيّم، والدرجة من ١٠٠.', 'For a teacher or parent: the student recites, the examiner follows and scores out of 100.')
              : context.qt('أسئلة متنوعة بخيارات متشابهة عن قصد، لتكشف الحفظ الحقيقي.', 'Varied questions with deliberately similar options, to reveal real memorisation.'),
          style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
      HifzSectionTitle(context.qt('النطاق', 'Scope')),
      _chipRow<_Scope>([
        if (_store.itemCount > 0) (_Scope.mine, context.qt('محفوظاتي', 'My memorisation')),
        if (_store.itemCount > 0) (_Scope.weak, context.qt('الأضعف', 'Weakest')),
        (_Scope.surah, context.qt('سورة', 'A surah')),
        (_Scope.juz, context.qt('جزء', 'A juz')),
      ], _scope, (v) => setState(() => _scope = v)),
      if (_scope == _Scope.surah) ...[
        const SizedBox(height: 10),
        OutlinedButton.icon(
          icon: const Icon(Icons.menu_book_rounded),
          label: Text(hifzSurahName(_surah, ar)),
          onPressed: () async {
            final s = await showHifzSurahPicker(context, selected: _surah);
            if (s != null) setState(() => _surah = s);
          },
        ),
      ],
      if (_scope == _Scope.juz) ...[
        const SizedBox(height: 10),
        DropdownButton<int>(
          value: _juz,
          isExpanded: true,
          items: [for (var j = 1; j <= 30; j++) DropdownMenuItem(value: j, child: Text(context.qt('الجزء ${qNum(j, true)}', 'Juz $j')))],
          onChanged: (v) => setState(() => _juz = v ?? 30),
        ),
      ],
      HifzSectionTitle(_oral ? context.qt('عدد المقاطع', 'Number of prompts') : context.qt('عدد الأسئلة', 'Number of questions')),
      _chipRow<int>([
        for (final n in (_oral ? const [3, 5, 10] : const [5, 10, 20])) (n, qNum(n, ar)),
      ], _count, (v) => setState(() => _count = v)),
      if (_oral) ...[
        HifzSectionTitle(context.qt('كم آية يتلو الطالب بعد كل مقطع؟', 'Ayahs to recite after each prompt')),
        _chipRow<int>([for (final n in const [2, 3, 5]) (n, qNum(n, ar))], _oralAyahs, (v) => setState(() => _oralAyahs = v)),
      ] else ...[
        HifzSectionTitle(context.qt('أنواع الأسئلة', 'Question types')),
        Wrap(spacing: 8, runSpacing: 8, children: [
          for (final t in HifzQType.values)
            FilterChip(
              label: Text(ar ? t.ar : t.en),
              selected: _types.contains(t),
              onSelected: (v) => setState(() {
                if (v) {
                  _types.add(t);
                } else if (_types.length > 1) {
                  _types.remove(t);
                }
              }),
            ),
        ]),
        SwitchListTile(
          contentPadding: EdgeInsets.zero,
          title: Text(context.qt('اختبار بوقت (٣٠ ثانية للسؤال)', 'Timed (30 s per question)')),
          value: _timed,
          onChanged: (v) => setState(() => _timed = v),
        ),
      ],
      if (_error.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 8), child: Text(_error, style: TextStyle(color: cs.error))),
      const SizedBox(height: 18),
      FilledButton.icon(
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
        icon: const Icon(Icons.play_arrow_rounded),
        label: Text(context.qt('ابدأ الاختبار', 'Start exam'), style: const TextStyle(fontSize: 16)),
        onPressed: _types.isEmpty ? null : _start,
      ),
      if (_store.exams.isNotEmpty) ...[
        HifzSectionTitle(context.qt('آخر اختباراتك', 'Recent exams')),
        for (final e in _store.exams.reversed.take(4))
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(
              backgroundColor: hifzStrengthColor(e.percent / 100).withValues(alpha: 0.18),
              child: Text(qNum(e.percent.round(), ar), style: TextStyle(fontWeight: FontWeight.bold, color: hifzStrengthColor(e.percent / 100))),
            ),
            title: Text(e.scope.isEmpty ? (e.kind == 'oral' ? context.qt('شفهي', 'Oral') : context.qt('أسئلة', 'Quiz')) : e.scope),
            subtitle: Text(hifzDateLabel(DateTime.fromMillisecondsSinceEpoch(e.ms), ar)),
            trailing: Text(HifzMessages.examGrade(e.percent, ar)),
          ),
      ],
    ]);
  }

  // ───────────────────────────── quiz view ─────────────────────────────

  Widget _quiz(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final q = _qs[_qi];
    final isOrder = q.type == HifzQType.wordOrder;

    return Column(children: [
      LinearProgressIndicator(value: (_qi + (_answered ? 1 : 0)) / _qs.length, minHeight: 4),
      Expanded(
        child: ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 20), children: [
          Row(children: [
            Text('${qNum(_qi + 1, ar)} / ${qNum(_qs.length, ar)}', style: TextStyle(color: cs.onSurfaceVariant)),
            const SizedBox(width: 10),
            Chip(label: Text(ar ? q.type.ar : q.type.en), visualDensity: VisualDensity.compact),
            const Spacer(),
            if (_timed && !_answered)
              Row(children: [
                Icon(Icons.timer_rounded, size: 18, color: _left <= 8 ? cs.error : cs.onSurfaceVariant),
                const SizedBox(width: 4),
                Text(qNum(_left < 0 ? 0 : _left, ar), style: TextStyle(fontWeight: FontWeight.bold, color: _left <= 8 ? cs.error : null)),
              ]),
          ]),
          const SizedBox(height: 10),
          Text(ar ? q.promptAr : q.promptEn, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 12),
          if (q.type == HifzQType.listen)
            ValueListenableBuilder<bool>(
              valueListenable: ReaderPlayback.instance.playing,
              builder: (_, playing, __) => HifzCard(
                onTap: () => playing ? ReaderPlayback.instance.stop() : _playListen(q),
                child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                  Icon(playing ? Icons.stop_circle_rounded : Icons.play_circle_fill_rounded, size: 42, color: cs.primary),
                  const SizedBox(width: 10),
                  Text(playing ? context.qt('إيقاف', 'Stop') : context.qt('أعد الاستماع', 'Play again')),
                ]),
              ),
            )
          else if (q.body.isNotEmpty)
            HifzCard(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18), child: HifzQuranText.text(q.body, fontSize: 25)),
          const SizedBox(height: 14),
          if (isOrder) ..._orderUi(context, q) else ..._optionsUi(context, q),
          if (_answered) ...[
            const SizedBox(height: 14),
            HifzCard(
              color: ((isOrder ? _lastWasCorrectOrder(q) : _chosen == q.correct) ? hifzGreen : const Color(0xFFC0563B)).withValues(alpha: 0.12),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(
                    (isOrder ? _lastWasCorrectOrder(q) : _chosen == q.correct)
                        ? context.qt('أحسنت! إجابة صحيحة ✓', 'Correct! ✓')
                        : (_chosen == -1 ? context.qt('انتهى الوقت ⏱', 'Time is up ⏱') : context.qt('الإجابة الصحيحة:', 'The right answer:')),
                    style: const TextStyle(fontWeight: FontWeight.bold)),
                if (!(isOrder ? _lastWasCorrectOrder(q) : _chosen == q.correct) || q.type == HifzQType.whichSurah || q.type == HifzQType.ayahNumber) ...[
                  const SizedBox(height: 8),
                  if (q.type == HifzQType.whichSurah || q.type == HifzQType.ayahNumber)
                    Text(q.reveal, style: const TextStyle(fontSize: 16))
                  else
                    HifzQuranText.text(q.reveal, fontSize: 22),
                ],
              ]),
            ),
            const SizedBox(height: 12),
            FilledButton(
              style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
              onPressed: _nextQuestion,
              child: Text(_qi + 1 >= _qs.length ? context.qt('عرض النتيجة', 'See result') : context.qt('التالي', 'Next')),
            ),
          ],
        ]),
      ),
    ]);
  }

  bool _lastWasCorrectOrder(HifzQuestion q) {
    final seq = [for (final i in _picked) q.pieces[i]];
    if (seq.length != q.answer.length) return false;
    for (var i = 0; i < seq.length; i++) {
      if (seq[i] != q.answer[i]) return false;
    }
    return true;
  }

  List<Widget> _optionsUi(BuildContext context, HifzQuestion q) {
    final cs = Theme.of(context).colorScheme;
    return [
      for (var i = 0; i < q.options.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 8),
          child: Material(
            color: !_answered
                ? cs.primary.withValues(alpha: 0.07)
                : (i == q.correct ? hifzGreen.withValues(alpha: 0.22) : (i == _chosen ? const Color(0xFFC0563B).withValues(alpha: 0.22) : cs.primary.withValues(alpha: 0.04))),
            borderRadius: BorderRadius.circular(16),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: _answered ? null : () => _submit(null, choice: i),
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
                child: Row(children: [
                  Expanded(
                    child: q.optionsAreQuran
                        ? HifzQuranText.text(q.options[i], fontSize: 22, align: TextAlign.center)
                        : Center(child: Text(q.options[i], style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600))),
                  ),
                  if (_answered && i == q.correct) const Icon(Icons.check_circle_rounded, color: hifzGreen),
                  if (_answered && i == _chosen && i != q.correct) const Icon(Icons.cancel_rounded, color: Color(0xFFC0563B)),
                ]),
              ),
            ),
          ),
        ),
    ];
  }

  List<Widget> _orderUi(BuildContext context, HifzQuestion q) {
    final cs = Theme.of(context).colorScheme;
    Widget chip(int i, {required bool inAnswer}) => ActionChip(
          backgroundColor: inAnswer ? cs.primary.withValues(alpha: 0.18) : cs.primary.withValues(alpha: 0.06),
          label: Directionality(textDirection: TextDirection.rtl, child: Text(q.pieces[i], style: const TextStyle(fontFamily: 'AmiriQuran', fontSize: 22))),
          onPressed: _answered
              ? null
              : () => setState(() {
                    if (inAnswer) {
                      _picked.remove(i);
                    } else {
                      _picked.add(i);
                    }
                  }),
        );
    return [
      Container(
        constraints: const BoxConstraints(minHeight: 70),
        width: double.infinity,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(border: Border.all(color: cs.outlineVariant), borderRadius: BorderRadius.circular(16)),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Wrap(spacing: 6, runSpacing: 6, children: [for (final i in _picked) chip(i, inAnswer: true)]),
        ),
      ),
      const SizedBox(height: 10),
      Directionality(
        textDirection: TextDirection.rtl,
        child: Wrap(spacing: 6, runSpacing: 6, children: [
          for (var i = 0; i < q.pieces.length; i++)
            if (!_picked.contains(i)) chip(i, inAnswer: false),
        ]),
      ),
      const SizedBox(height: 14),
      if (!_answered)
        FilledButton(
          style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
          onPressed: _picked.length == q.pieces.length ? _checkOrder : null,
          child: Text(context.qt('تحقّق', 'Check')),
        ),
    ];
  }

  // ───────────────────────────── oral view ─────────────────────────────

  Widget _oralView(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final g = _prompts[_oi];
    final (s, a) = QuranMeta.fromGlobal(g);
    final last = math.min(QuranMeta.ayahCount(s), a + _oralAyahs);
    Widget score(int pts, String label, Color c) => Expanded(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 3),
            child: FilledButton(
              style: FilledButton.styleFrom(backgroundColor: c, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 12)),
              onPressed: () => _oralGrade(pts),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
                Text(qNum(pts, ar), style: const TextStyle(fontSize: 12)),
              ]),
            ),
          ),
        );

    return Column(children: [
      LinearProgressIndicator(value: _oi / _prompts.length, minHeight: 4),
      Expanded(
        child: ListView(padding: const EdgeInsets.fromLTRB(20, 14, 20, 20), children: [
          Text('${qNum(_oi + 1, ar)} / ${qNum(_prompts.length, ar)}', style: TextStyle(color: cs.onSurfaceVariant)),
          const SizedBox(height: 8),
          Text(context.qt('اقرأ هذه الآية على الطالب:', 'Read this ayah to the student:'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
          const SizedBox(height: 4),
          Text(hifzRangeLabel(s, a, a, ar), style: TextStyle(color: cs.onSurfaceVariant)),
          const SizedBox(height: 10),
          HifzCard(padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 18), child: HifzQuranText(words: HifzText.ayahWords(s, a), fontSize: 26, numberAfter: a)),
          const SizedBox(height: 14),
          HifzCard(
            color: hifzGold.withValues(alpha: 0.14),
            child: Row(children: [
              const Icon(Icons.record_voice_over_rounded, color: hifzGold),
              const SizedBox(width: 10),
              Expanded(
                child: Text(context.qt('اطلب من الطالب أن يكمل من الآية ${qNum(a + 1, true)} إلى ${qNum(last, true)} من حفظه.', 'Ask the student to continue from ayah ${a + 1} to $last from memory.')),
              ),
            ]),
          ),
          const SizedBox(height: 12),
          if (!_shown)
            OutlinedButton.icon(
              style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
              icon: const Icon(Icons.visibility_rounded),
              label: Text(context.qt('أظهر الإجابة للمُمتحِن', 'Show the answer to the examiner')),
              onPressed: () => setState(() => _shown = true),
            )
          else ...[
            HifzCard(
              child: Column(children: [
                for (var k = a + 1; k <= last; k++)
                  HifzQuranText(words: HifzText.ayahWords(s, k), fontSize: 24, numberAfter: k),
              ]),
            ),
            const SizedBox(height: 14),
            Text(context.qt('قيّم تلاوة الطالب:', 'Score the student’s recitation:'), style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Row(children: [
              score(10, context.qt('متقن', 'Flawless'), hifzGreen),
              score(7, context.qt('تردّد', 'Hesitant'), const Color(0xFF8FB35A)),
              score(4, context.qt('أخطاء', 'Mistakes'), const Color(0xFFD08A2E)),
              score(0, context.qt('لم يعرف', 'Failed'), const Color(0xFFC0563B)),
            ]),
          ],
        ]),
      ),
    ]);
  }

  // ───────────────────────────── result ─────────────────────────────

  Widget _resultView(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final r = _result!;
    final pct = r.percent;
    final col = hifzStrengthColor(pct / 100);
    final oralWeak = _oralRecs.where((e) => e.points < 10).toList();

    return ListView(padding: const EdgeInsets.all(22), children: [
      const SizedBox(height: 6),
      Center(
        child: HifzRing(
          value: pct / 100,
          size: 170,
          stroke: 13,
          color: col,
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text('${qNum(pct.round(), ar)}%', style: const TextStyle(fontSize: 36, fontWeight: FontWeight.bold)),
            Text(HifzMessages.examGrade(pct, ar), style: TextStyle(color: col, fontWeight: FontWeight.bold)),
          ]),
        ),
      ),
      const SizedBox(height: 14),
      Text(
          r.kind == 'oral'
              ? context.qt('${qNum(r.score, true)} من ${qNum(r.total * 10, true)} درجة', '${r.score} of ${r.total * 10} points')
              : context.qt('${qNum(r.score, true)} صحيحة من ${qNum(r.total, true)}', '${r.score} correct of ${r.total}'),
          textAlign: TextAlign.center,
          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w600)),
      const SizedBox(height: 4),
      Text(
          pct >= 85
              ? context.qt('ما شاء الله، حفظ متقن 🌟', 'Masha’Allah, a solid memorisation 🌟')
              : (pct >= 60 ? context.qt('أداء جيد — راجع مواضع الخطأ لتثبيتها.', 'Good — review the weak spots to lock them in.') : context.qt('لا بأس، هذا الاختبار يكشف ما يحتاج مراجعة. سنعيده لك قريبًا.', 'That is fine — this exam shows what needs work. It will come back soon.')),
          textAlign: TextAlign.center,
          style: TextStyle(color: cs.onSurfaceVariant)),
      const SizedBox(height: 16),
      Row(children: [
        Expanded(child: HifzStat(Icons.timer_rounded, cs.primary, hifzMinutes(r.seconds, ar), context.qt('الوقت', 'Time'))),
        const SizedBox(width: 8),
        Expanded(child: HifzStat(Icons.insights_rounded, hifzGold, '${qNum(_store.examAverage.round(), ar)}%', context.qt('متوسط اختباراتك', 'Your average'))),
      ]),
      if (r.kind == 'quiz' && _wrong.isNotEmpty) ...[
        HifzSectionTitle(context.qt('أخطاؤك (${qNum(_wrong.length, true)})', 'Your mistakes (${_wrong.length})')),
        for (final w in _wrong)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: HifzCard(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(ar ? w.q.type.ar : w.q.type.en, style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
                const SizedBox(height: 6),
                if (w.q.type == HifzQType.whichSurah || w.q.type == HifzQType.ayahNumber) ...[
                  HifzQuranText.text(w.q.body, fontSize: 20),
                  const SizedBox(height: 4),
                  Text(w.q.reveal, style: const TextStyle(fontWeight: FontWeight.bold)),
                ] else
                  HifzQuranText.text(w.q.reveal, fontSize: 21),
              ]),
            ),
          ),
        Text(context.qt('الأجزاء التي أخطأت فيها أُعيدت إلى مراجعة اليوم تلقائيًا.', 'The portions you missed were added back to today’s review automatically.'),
            style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant)),
      ],
      if (r.kind == 'oral' && oralWeak.isNotEmpty) ...[
        HifzSectionTitle(context.qt('مواضع تحتاج مراجعة', 'Spots to revise')),
        for (final e in oralWeak)
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: CircleAvatar(backgroundColor: hifzStrengthColor(e.points / 10).withValues(alpha: 0.2), child: Text(qNum(e.points, ar))),
            title: Text(() {
              final (s, a) = QuranMeta.fromGlobal(e.global);
              return hifzRangeLabel(s, a, a, ar);
            }()),
          ),
      ],
      const SizedBox(height: 18),
      FilledButton.icon(
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(52)),
        icon: const Icon(Icons.replay_rounded),
        label: Text(context.qt('اختبار جديد', 'New exam')),
        onPressed: () => setState(() {
          _phase = _Phase.setup;
          _result = null;
        }),
      ),
      const SizedBox(height: 8),
      if (_store.dueCount() > 0)
        OutlinedButton.icon(
          style: OutlinedButton.styleFrom(minimumSize: const Size.fromHeight(50)),
          icon: const Icon(Icons.repeat_rounded),
          label: Text(context.qt('راجع الآن (${qNum(_store.dueCount(), true)})', 'Review now (${_store.dueCount()})')),
          onPressed: () => Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const HifzReviewScreen())),
        ),
    ]);
  }
}
