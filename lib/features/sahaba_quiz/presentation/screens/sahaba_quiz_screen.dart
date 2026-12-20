import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:boshra/l10n/app_localizations.dart';
import 'package:boshra/features/quran/data/quran_i18n.dart';
import '../../data/sahaba_challenge_store.dart';
import '../../data/sahaba_questions.dart';
import '../../data/sahaba_quiz_store.dart';
import '../widgets/quiz_sheets.dart';
import '../widgets/quiz_ui.dart';
import 'sahaba_challenge_screen.dart';

class _Insight {
  final String emoji, title, body;
  final Color color;
  final VoidCallback? onTap;
  const _Insight(this.emoji, this.title, this.body, this.color, {this.onTap});
}

/// "Guess the Companion": one question per day (365 in a year, easy / medium / hard).
/// Today's question and any missed day can be answered; upcoming days stay locked.
class SahabaQuizScreen extends StatefulWidget {
  const SahabaQuizScreen({super.key});

  @override
  State<SahabaQuizScreen> createState() => _SahabaQuizScreenState();
}

class _SahabaQuizScreenState extends State<SahabaQuizScreen> with WidgetsBindingObserver {
  final ScrollController _scroll = ScrollController();
  final GlobalKey _questionKey = GlobalKey();
  final GlobalKey _resultKey = GlobalKey();
  QuizProgress? _p;
  ChallengeState? _ch;
  SahabaQuestion? _q;
  QuizResult? _result;
  List<int> _order = const [0, 1, 2, 3];
  int? _picked; // index in the displayed order
  int _day = 0; // the day number of the question on screen
  int _shownMissed = 7;

  bool get _isToday => _p != null && _day == _p!.today;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _init();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scroll.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refreshDay();
  }

  Future<void> _init() async {
    final p = await SahabaQuizStore.load();
    if (!mounted) return;
    setState(() => _p = p);
    if (!p.dailyDone) _show(p.today);
    _loadChallenge();
  }

  Future<void> _loadChallenge() async {
    final c = await SahabaChallengeStore.load();
    if (!mounted) return;
    setState(() => _ch = c);
  }

  /// The app was left open across midnight: surface the new day's question.
  Future<void> _refreshDay() async {
    final old = _p;
    if (old == null) return;
    final fresh = await SahabaQuizStore.load();
    if (!mounted || fresh.today == old.today || _picked != null) return;
    setState(() => _p = fresh);
    if (!fresh.dailyDone) {
      _show(fresh.today);
    } else {
      setState(() => _q = null);
    }
    _loadChallenge();
  }

  /// Opens the question of [day]. Upcoming days can never be opened.
  void _show(int day) {
    final p = _p;
    if (p == null || day > p.today || p.answered.containsKey(day)) return;
    final q = SahabaQuestions.forDay(day, p.userSeed);
    final order = [0, 1, 2, 3]..shuffle();
    setState(() {
      _q = q;
      _day = day;
      _order = order;
      _picked = null;
      _result = null;
    });
    if (_scroll.hasClients) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final ctx = _questionKey.currentContext;
        if (!mounted || ctx == null) return;
        Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 450), curve: Curves.easeOutCubic, alignment: 0.02);
      });
    }
  }

  void _openNextMissed() {
    final p = _p;
    if (p == null || p.missedDays.isEmpty) return;
    HapticFeedback.selectionClick();
    _show(p.missedDays.first);
  }

  void _revealResult() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ctx = _resultKey.currentContext;
      if (!mounted || ctx == null) return;
      Scrollable.ensureVisible(ctx, duration: const Duration(milliseconds: 450), curve: Curves.easeOutCubic, alignment: 0.55);
    });
  }

  Future<void> _pick(int displayIndex) async {
    final q = _q;
    if (q == null || _picked != null) return;
    final correct = _order[displayIndex] == q.answer;
    final wasToday = _isToday;
    HapticFeedback.selectionClick();
    setState(() => _picked = displayIndex);
    final res = await SahabaQuizStore.record(day: _day, level: q.level, correct: correct);
    final p = await SahabaQuizStore.load();
    if (!mounted) return;
    setState(() {
      _p = p;
      _result = res;
    });
    _revealResult();
    if (res == null) return;
    if (correct) {
      HapticFeedback.mediumImpact();
      await Future.delayed(const Duration(milliseconds: 450));
      if (!mounted) return;
      final gifts = SahabaQuestions.gifts;
      final gift = gifts[(res.totalCorrect - 1) % gifts.length];
      await showDialog<void>(
        context: context,
        barrierDismissible: true,
        builder: (_) => SahabaRewardDialog(
          gift: gift,
          points: res.pointsGained,
          streak: res.streak,
          daily: wasToday,
          newLevelUnlocked: res.newLevelUnlocked,
          level: SahabaQuestions.levelFor(p.points),
          medalNumber: ((res.totalCorrect - 1) % gifts.length) + 1,
          medalTotal: gifts.length,
        ),
      );
      if (!mounted) return;
      _revealResult();
    } else {
      HapticFeedback.lightImpact();
    }
    _loadChallenge();
  }

  Future<void> _openArena() async {
    HapticFeedback.selectionClick();
    await Navigator.push(context, MaterialPageRoute<void>(builder: (_) => const SahabaChallengeScreen()));
    final fresh = await SahabaQuizStore.load();
    if (!mounted) return;
    setState(() => _p = fresh);
    _loadChallenge();
  }

  // ------------------------------------------------------------------ helpers

  String _dayLabel(BuildContext context, int day, int today) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final diff = today - day;
    final d = DateTime(2024, 1, 1 + day);
    final date = '${qNum(d.day, ar)}/${qNum(d.month, ar)}';
    if (diff == 0) return l10n.sahabaTodayDate(date);
    if (diff == 1) return l10n.sahabaYesterdayDate(date);
    if (diff == 2) return l10n.sahabaTwoDaysAgoDate(date);
    return l10n.sahabaDaysAgoDate(qNum(diff, ar), date);
  }

  bool get _chestReady {
    final c = _ch, p = _p;
    return c != null && p != null && p.dailyDone && c.dailyTenDone && c.combo && !c.chestClaimed;
  }

  _Insight _insight(BuildContext context, QuizProgress p) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final next = SahabaQuestions.nextLevel(p.points);
    final toNext = next == null ? null : next.minPoints - p.points;
    final hour = DateTime.now().hour;
    final greet = hour < 12
        ? l10n.sahabaGreetMorning
        : (hour < 18 ? l10n.sahabaGreetAfternoon : l10n.sahabaGreetEvening);
    final right = p.answered.values.where((v) => v).length;
    final accuracy = p.answered.isEmpty ? 0 : (right * 100 / p.answered.length).round();

    if (p.answered.isEmpty) {
      return _Insight('🌱', l10n.sahabaJourneyBeginsTitle, l10n.sahabaJourneyBeginsBody, Qz.good);
    }
    if (!p.dailyDone && p.streak >= 2) {
      return _Insight('🔥', l10n.sahabaStreakWaitingTitle(qNum(p.streak, ar)), l10n.sahabaStreakWaitingBody, Qz.warn);
    }
    if (!p.dailyDone) {
      return _Insight('🎯', greet, l10n.sahabaTodayReadyBody, Qz.sky);
    }
    if (_chestReady) {
      return _Insight('🎁', l10n.sahabaChestReadyTitle, l10n.sahabaChestReadyBody, Qz.gold, onTap: _openArena);
    }
    if (toNext != null && toNext <= 30) {
      return _Insight('🚀', l10n.sahabaAlmostRankTitle,
          l10n.sahabaAlmostRankBody(qNum(toNext, ar), ar ? next!.ar : next!.en), Qz.gold);
    }
    if (p.missed > 0) {
      return _Insight('📚', l10n.sahabaMissedCountTitle(qNum(p.missed, ar)), l10n.sahabaMissedCountBody, Qz.sky, onTap: _openNextMissed);
    }
    if (accuracy >= 80) {
      return _Insight('🌟', l10n.sahabaOutstandingTitle, l10n.sahabaOutstandingBody(qNum(accuracy, ar)), Qz.good);
    }
    return _Insight('🌿', l10n.sahabaWellDoneTodayTitle, l10n.sahabaWellDoneTodayBody, Qz.good);
  }

  SliverToBoxAdapter _box(double hp, double top, Widget child) =>
      SliverToBoxAdapter(child: Padding(padding: EdgeInsetsDirectional.fromSTEB(hp, top, hp, 0), child: child));

  // ------------------------------------------------------------------ build

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final p = _p;
    final w = MediaQuery.sizeOf(context).width;
    final hp = max(16.0, (w - 640) / 2);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        scrolledUnderElevation: 0,
        title: Text(l10n.sahabaTitle, style: const TextStyle(fontWeight: FontWeight.w800)),
        actions: [
          if (p != null)
            IconButton(
              tooltip: l10n.sahabaSeerahRanks,
              icon: const Icon(Icons.military_tech_rounded),
              onPressed: () => showLevelsSheet(context, p.points),
            ),
        ],
      ),
      body: p == null
          ? const Center(child: CircularProgressIndicator())
          : CustomScrollView(
              controller: _scroll,
              slivers: [
                _box(hp, 6, _hero(context, p)),
                _box(hp, 12, FadeSlideIn(delay: const Duration(milliseconds: 120), child: _coach(context, cs, _insight(context, p)))),
                _box(hp, 12, FadeSlideIn(delay: const Duration(milliseconds: 200), child: _arenaCard(context, p))),
                _box(
                  hp,
                  18,
                  KeyedSubtree(
                    key: _questionKey,
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 380),
                      switchInCurve: Curves.easeOutCubic,
                      transitionBuilder: (child, anim) => FadeTransition(
                        opacity: anim,
                        child: SlideTransition(
                          position: Tween<Offset>(begin: const Offset(0, 0.04), end: Offset.zero).animate(anim),
                          child: child,
                        ),
                      ),
                      child: _q != null
                          ? KeyedSubtree(key: ValueKey('q$_day'), child: _questionCard(context, cs, p))
                          : KeyedSubtree(key: const ValueKey('done'), child: _doneCard(context, cs, p)),
                    ),
                  ),
                ),
                _box(hp, 24, _journey(context, cs, p)),
                ..._missedSlivers(context, cs, p, hp),
                ..._giftSlivers(context, cs, p, hp),
                const SliverToBoxAdapter(child: SizedBox(height: 40)),
              ],
            ),
    );
  }

  // ------------------------------------------------------------------ hero

  Widget _hero(BuildContext context, QuizProgress p) {
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final lvl = SahabaQuestions.levelFor(p.points);
    final next = SahabaQuestions.nextLevel(p.points);
    final progress = next == null ? 1.0 : (p.points - lvl.minPoints) / (next.minPoints - lvl.minPoints);
    final right = p.answered.values.where((v) => v).length;
    final accuracy = p.answered.isEmpty ? 0 : (right * 100 / p.answered.length).round();
    final colors = Qz.hero(cs);
    return Pressable(
      scale: 0.985,
      onTap: () => showLevelsSheet(context, p.points),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors),
          boxShadow: [BoxShadow(color: colors.first.withValues(alpha: 0.35), blurRadius: 22, offset: const Offset(0, 10))],
        ),
        clipBehavior: Clip.antiAlias,
        child: Stack(
          children: [
            const PatternLayer(),
            Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Row(
                    children: [
                      LevelRing(progress: progress, emoji: lvl.emoji, size: 88),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(l10n.sahabaYourRankUpper,
                                style: TextStyle(color: Colors.white.withValues(alpha: 0.65), fontSize: 11.5, fontWeight: FontWeight.w700)),
                            Text(context.qt(lvl.ar, lvl.en),
                                style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w900, height: 1.25)),
                            const SizedBox(height: 4),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.baseline,
                              textBaseline: TextBaseline.alphabetic,
                              children: [
                                AnimatedCount(value: p.points, style: const TextStyle(color: Qz.gold, fontSize: 26, fontWeight: FontWeight.w900)),
                                const SizedBox(width: 5),
                                Text(l10n.sahabaPointsUnit,
                                    style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 13, fontWeight: FontWeight.w600)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (p.streak > 0)
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                          decoration: BoxDecoration(
                            color: Qz.warn.withValues(alpha: 0.22),
                            borderRadius: BorderRadius.circular(16),
                            border: Border.all(color: Qz.warn.withValues(alpha: 0.6)),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              const Text('🔥', style: TextStyle(fontSize: 20)),
                              Text(qNum(p.streak, ar), style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15)),
                            ],
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: TweenAnimationBuilder<double>(
                      tween: Tween<double>(begin: 0, end: progress.clamp(0.0, 1.0).toDouble()),
                      duration: const Duration(milliseconds: 900),
                      curve: Curves.easeOutCubic,
                      builder: (_, v, __) => LinearProgressIndicator(
                        value: v,
                        minHeight: 8,
                        backgroundColor: Colors.white.withValues(alpha: 0.18),
                        valueColor: const AlwaysStoppedAnimation(Qz.gold),
                      ),
                    ),
                  ),
                  const SizedBox(height: 7),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          next == null
                              ? l10n.sahabaHighestRankReached
                              : l10n.sahabaPtsToRank(qNum(next.minPoints - p.points, ar), '${ar ? next.ar : next.en} ${next.emoji}'),
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontSize: 12.5),
                        ),
                      ),
                      Icon(Icons.arrow_forward_ios_rounded, size: 12, color: Colors.white.withValues(alpha: 0.6)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      HeroStat(emoji: '📝', value: qNum(p.answered.length, ar), label: l10n.sahabaStatAnswered),
                      const SizedBox(width: 8),
                      HeroStat(emoji: '🎯', value: '${qNum(accuracy, ar)}%', label: l10n.sahabaStatAccuracy),
                      const SizedBox(width: 8),
                      HeroStat(emoji: '🏅', value: qNum(min(p.correct, SahabaQuestions.gifts.length), ar), label: l10n.sahabaStatMedals),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _coach(BuildContext context, ColorScheme cs, _Insight ins) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 350),
      child: KeyedSubtree(
        key: ValueKey(ins.title),
        child: Pressable(
          onTap: ins.onTap,
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: LinearGradient(colors: [ins.color.withValues(alpha: 0.16), ins.color.withValues(alpha: 0.05)]),
              border: Border.all(color: ins.color.withValues(alpha: 0.4)),
            ),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: ins.color.withValues(alpha: 0.2)),
                  child: Text(ins.emoji, style: const TextStyle(fontSize: 23)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ins.title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15, height: 1.3)),
                      const SizedBox(height: 2),
                      Text(ins.body, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13, height: 1.45)),
                    ],
                  ),
                ),
                if (ins.onTap != null) Icon(Icons.arrow_forward_ios_rounded, size: 15, color: cs.onSurfaceVariant),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _arenaCard(BuildContext context, QuizProgress p) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final c = _ch;
    String sub;
    if (c == null) {
      sub = l10n.sahabaArenaDefaultSub;
    } else if (_chestReady) {
      sub = l10n.sahabaArenaChestSub;
    } else if (!c.dailyTenDone) {
      sub = c.marks.isEmpty
          ? l10n.sahabaArenaDailyWaiting
          : l10n.sahabaArenaDailyLeft(qNum(SahabaChallengeStore.dailyCount - c.marks.length, ar));
    } else {
      sub = l10n.sahabaArenaSurvivalBest(qNum(c.best, ar));
    }
    final hot = c != null && (_chestReady || !c.dailyTenDone);
    return Pressable(
      onTap: _openArena,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(24),
          gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF3B2A12), Color(0xFF1B1308)]),
          border: Border.all(color: Qz.gold.withValues(alpha: 0.55), width: 1.4),
          boxShadow: [BoxShadow(color: Qz.gold.withValues(alpha: 0.18), blurRadius: 18, offset: const Offset(0, 6))],
        ),
        child: Row(
          children: [
            Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  width: 54,
                  height: 54,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(shape: BoxShape.circle, color: Qz.gold.withValues(alpha: 0.18)),
                  child: const Text('⚔️', style: TextStyle(fontSize: 27)),
                ),
                if (hot)
                  PositionedDirectional(
                    top: -2,
                    end: -2,
                    child: Container(
                      width: 14,
                      height: 14,
                      decoration: BoxDecoration(
                        color: Qz.bad,
                        shape: BoxShape.circle,
                        border: Border.all(color: const Color(0xFF1B1308), width: 2),
                      ),
                    ),
                  ),
              ],
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.sahabaArenaTitle,
                      style: const TextStyle(color: Qz.gold, fontSize: 18, fontWeight: FontWeight.w900)),
                  const SizedBox(height: 3),
                  Text(sub, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 12.8, height: 1.4)),
                ],
              ),
            ),
            const Icon(Icons.arrow_forward_ios_rounded, size: 16, color: Qz.gold),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------------------ question

  Widget _questionCard(BuildContext context, ColorScheme cs, QuizProgress p) {
    final l10n = AppLocalizations.of(context)!;
    final q = _q!;
    final answered = _picked != null;
    final wasCorrect = answered && _order[_picked!] == q.answer;
    final today = _isToday;
    final colors = Qz.hero(cs);
    final base = SahabaQuestions.basePoints(q.level);
    final potential = today ? base + (p.streak >= 2 ? 5 : 0) : (base / 2).ceil();
    final ar = context.isAr;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.6)),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.08), blurRadius: 18, offset: const Offset(0, 8))],
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors)),
            child: Stack(
              children: [
                const PatternLayer(alpha: 0.06),
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 16, 18, 20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
                            decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(20)),
                            child: Text(
                              today
                                  ? l10n.sahabaQuestionOfDay
                                  : '📅 ${_dayLabel(context, _day, p.today)}',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12.5),
                            ),
                          ),
                          DifficultyChip(level: q.level),
                          if (!answered)
                            Pill(
                              text: l10n.sahabaPlusPts(qNum(potential, ar)),
                              emoji: '⭐',
                              color: Qz.gold,
                            ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(context.qt(q.qAr, q.qEn),
                          style: const TextStyle(color: Colors.white, fontSize: 21, fontWeight: FontWeight.w800, height: 1.6)),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            color: cs.surfaceContainerHighest.withValues(alpha: 0.35),
            padding: const EdgeInsets.fromLTRB(14, 16, 14, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (var i = 0; i < 4; i++)
                  FadeSlideIn(
                    key: ValueKey('opt$_day-$i'),
                    delay: Duration(milliseconds: 120 + 70 * i),
                    child: QuizOption(
                      letter: Qz.letter(context, i),
                      text: context.qt(q.ar[_order[i]], q.en[_order[i]]),
                      state: !answered
                          ? OptionState.idle
                          : (_order[i] == q.answer ? OptionState.correct : (_picked == i ? OptionState.wrong : OptionState.dimmed)),
                      onTap: answered ? null : () => _pick(i),
                    ),
                  ),
                AnimatedSize(
                  duration: const Duration(milliseconds: 320),
                  curve: Curves.easeOutCubic,
                  alignment: Alignment.topCenter,
                  child: answered ? _resultPanel(context, cs, p, q, wasCorrect) : const SizedBox(width: double.infinity),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _resultPanel(BuildContext context, ColorScheme cs, QuizProgress p, SahabaQuestion q, bool ok) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final remaining = p.missedDays.length;
    final res = _result;
    final tone = ok ? Qz.good : Qz.warn;
    return Padding(
      key: _resultKey,
      padding: const EdgeInsets.only(top: 6),
      child: FadeSlideIn(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: tone.withValues(alpha: 0.13),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: tone.withValues(alpha: 0.45)),
              ),
              child: Row(
                children: [
                  Icon(ok ? Icons.celebration_rounded : Icons.lightbulb_rounded, color: tone, size: 28),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(ok ? l10n.sahabaWellDone : l10n.sahabaNotThisTime,
                            style: TextStyle(color: tone, fontWeight: FontWeight.w900, fontSize: 16.5)),
                        if (!ok)
                          Padding(
                            padding: const EdgeInsets.only(top: 2),
                            child: Text(l10n.sahabaAnswerPrefix(ar ? q.ar[q.answer] : q.en[q.answer]),
                                style: const TextStyle(fontWeight: FontWeight.w700, height: 1.4)),
                          ),
                      ],
                    ),
                  ),
                  if (ok && res != null && res.pointsGained > 0)
                    Pill(text: l10n.sahabaPlusPts(qNum(res.pointsGained, ar)), emoji: '⭐', color: Qz.goldDeep, filled: true),
                ],
              ),
            ),
            const SizedBox(height: 10),
            SoftCard(
              color: cs.surface,
              padding: const EdgeInsets.all(14),
              radius: 18,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('📖', style: TextStyle(fontSize: 22)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.sahabaDidYouKnow,
                            style: TextStyle(color: cs.primary, fontWeight: FontWeight.w800, fontSize: 12.5)),
                        const SizedBox(height: 3),
                        Text(context.qt(q.expAr, q.expEn), style: const TextStyle(height: 1.65, fontSize: 14.5)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            if (!ok)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: Text(l10n.sahabaNiceTry,
                    textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant)),
              ),
            const SizedBox(height: 14),
            if (remaining > 0)
              FilledButton.icon(
                style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                onPressed: _openNextMissed,
                icon: const Icon(Icons.history_rounded),
                label: Text(l10n.sahabaMissedBtnLeft(qNum(remaining, ar)),
                    style: const TextStyle(fontWeight: FontWeight.w800)),
              )
            else
              Column(
                children: [
                  Text(l10n.sahabaFinishedAll,
                      style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(l10n.sahabaNewQuestionIn, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
                      MidnightCountdown(style: TextStyle(color: cs.primary, fontWeight: FontWeight.w800, fontSize: 14)),
                    ],
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _doneCard(BuildContext context, ColorScheme cs, QuizProgress p) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final ok = p.dailyCorrect;
    final tone = ok ? Qz.good : Qz.warn;
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 22),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(28),
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [tone.withValues(alpha: 0.16), cs.surfaceContainerHighest.withValues(alpha: 0.35)]),
        border: Border.all(color: tone.withValues(alpha: 0.4)),
      ),
      child: Column(
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: 1),
            duration: const Duration(milliseconds: 900),
            curve: Curves.elasticOut,
            builder: (_, v, child) => Transform.scale(scale: v.clamp(0.0, 1.3), child: child),
            child: Container(
              width: 88,
              height: 88,
              alignment: Alignment.center,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: tone.withValues(alpha: 0.18),
                border: Border.all(color: tone, width: 2.5),
              ),
              child: Text(ok ? '✅' : '🌿', style: const TextStyle(fontSize: 42)),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            ok ? l10n.sahabaAcedToday : l10n.sahabaAttemptDone,
            textAlign: TextAlign.center,
            style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w900),
          ),
          const SizedBox(height: 4),
          Text(
            ok ? l10n.sahabaKeepStreakTomorrow : l10n.sahabaTomorrowNewChance,
            textAlign: TextAlign.center,
            style: TextStyle(color: cs.onSurfaceVariant),
          ),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(color: cs.surface, borderRadius: BorderRadius.circular(18), border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.6))),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('🔒', style: TextStyle(fontSize: 18)),
                const SizedBox(width: 8),
                Text(l10n.sahabaTomorrowQuestionIn, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13.5)),
                MidnightCountdown(style: TextStyle(color: cs.primary, fontWeight: FontWeight.w900, fontSize: 17)),
              ],
            ),
          ),
          if (p.missed > 0) ...[
            const SizedBox(height: 14),
            FilledButton.icon(
              style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
              onPressed: _openNextMissed,
              icon: const Icon(Icons.history_rounded),
              label: Text(l10n.sahabaAnswerMissedBtn(qNum(p.missed, ar)),
                  style: const TextStyle(fontWeight: FontWeight.w800)),
            ),
          ],
        ],
      ),
    );
  }

  // ------------------------------------------------------------------ journey ribbon

  Widget _journey(BuildContext context, ColorScheme cs, QuizProgress p) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final from = max(p.startDay, p.today - 13);
    final days = [for (var d = p.today; d >= from; d--) d];
    final ok = days.where((d) => p.answered[d] == true).length;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SectionTitle(
          title: l10n.sahabaYourJourney,
          subtitle: l10n.sahabaJourneySub(qNum(days.length, ar), qNum(ok, ar)),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 92,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            itemCount: days.length,
            separatorBuilder: (_, __) => const SizedBox(width: 8),
            itemBuilder: (_, i) => _dayChip(context, cs, p, days[i]),
          ),
        ),
      ],
    );
  }

  Widget _dayChip(BuildContext context, ColorScheme cs, QuizProgress p, int d) {
    final date = DateTime(2024, 1, 1 + d);
    final isToday = d == p.today;
    final ans = p.answered[d];
    final selected = _q != null && _day == d && _picked == null;
    final Color c;
    final IconData icon;
    if (ans == true) {
      c = Qz.good;
      icon = Icons.check_rounded;
    } else if (ans == false) {
      c = Qz.bad;
      icon = Icons.close_rounded;
    } else if (isToday) {
      c = Qz.gold;
      icon = Icons.bolt_rounded;
    } else {
      c = Qz.warn;
      icon = Icons.priority_high_rounded;
    }
    final l10n = AppLocalizations.of(context)!;
    final wdNames = [l10n.hifzDayMon, l10n.hifzDayTue, l10n.hifzDayWed, l10n.hifzDayThu, l10n.hifzDayFri, l10n.hifzDaySat, l10n.hifzDaySun];
    final label = isToday ? l10n.todayLabel : wdNames[date.weekday - 1];
    return Pressable(
      onTap: () {
        HapticFeedback.selectionClick();
        if (ans != null) {
          showReviewSheet(context,
              q: SahabaQuestions.forDay(d, p.userSeed), wasCorrect: ans, dayLabel: _dayLabel(context, d, p.today));
        } else {
          _show(d);
        }
      },
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 250),
        width: 58,
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
          color: c.withValues(alpha: ans != null ? 0.13 : 0.08),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: selected ? cs.primary : c.withValues(alpha: isToday ? 0.9 : 0.4), width: selected || isToday ? 2 : 1.2),
          boxShadow: isToday && ans == null ? [BoxShadow(color: Qz.gold.withValues(alpha: 0.3), blurRadius: 10)] : const [],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(label, style: TextStyle(fontSize: 11.5, fontWeight: FontWeight.w700, color: cs.onSurfaceVariant)),
            ),
            Text(qNum(date.day, context.isAr), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w900)),
            Container(
              width: 22,
              height: 22,
              decoration: BoxDecoration(shape: BoxShape.circle, color: c),
              child: Icon(icon, size: 15, color: Colors.white),
            ),
          ],
        ),
      ),
    );
  }

  // ------------------------------------------------------------------ missed

  List<Widget> _missedSlivers(BuildContext context, ColorScheme cs, QuizProgress p, double hp) {
    final l10n = AppLocalizations.of(context)!;
    final days = p.missedDays;
    if (days.isEmpty) return const [];
    final ar = context.isAr;
    final shown = days.take(_shownMissed).toList();
    return [
      _box(
        hp,
        26,
        SectionTitle(
          title: l10n.sahabaMissedSectionTitle(qNum(days.length, ar)),
          subtitle: l10n.sahabaMissedSectionSub,
          trailing: TextButton(onPressed: _openNextMissed, child: Text(l10n.sahabaStartBtn)),
        ),
      ),
      SliverPadding(
        padding: EdgeInsetsDirectional.fromSTEB(hp, 10, hp, 0),
        sliver: SliverList(
          delegate: SliverChildBuilderDelegate(
            (ctx, i) {
              if (i == shown.length) {
                return days.length > _shownMissed
                    ? Center(
                        child: TextButton(
                          onPressed: () => setState(() => _shownMissed += 10),
                          child: Text(l10n.sahabaShowMoreBtn),
                        ),
                      )
                    : const SizedBox.shrink();
              }
              final d = shown[i];
              final level = SahabaQuestions.forDay(d, p.userSeed).level;
              final half = (SahabaQuestions.basePoints(level) / 2).ceil();
              final active = _q != null && _day == d;
              return Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Pressable(
                  onTap: () => _show(d),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 220),
                    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                    decoration: BoxDecoration(
                      color: active ? cs.primary.withValues(alpha: 0.12) : cs.surfaceContainerHighest.withValues(alpha: 0.4),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: active ? cs.primary : cs.outlineVariant.withValues(alpha: 0.5), width: active ? 1.8 : 1),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 40,
                          height: 40,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(color: Qz.warn.withValues(alpha: 0.16), borderRadius: BorderRadius.circular(13)),
                          child: const Text('❓', style: TextStyle(fontSize: 20)),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(_dayLabel(context, d, p.today), style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 14.5)),
                              const SizedBox(height: 5),
                              Wrap(
                                spacing: 8,
                                runSpacing: 4,
                                crossAxisAlignment: WrapCrossAlignment.center,
                                children: [
                                  DifficultyChip(level: level),
                                  Text('⭐ +${qNum(half, ar)}', style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5, fontWeight: FontWeight.w700)),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Icon(Icons.arrow_forward_ios_rounded, size: 15, color: cs.onSurfaceVariant),
                      ],
                    ),
                  ),
                ),
              );
            },
            childCount: shown.length + 1,
          ),
        ),
      ),
    ];
  }

  // ------------------------------------------------------------------ medals

  List<Widget> _giftSlivers(BuildContext context, ColorScheme cs, QuizProgress p, double hp) {
    final l10n = AppLocalizations.of(context)!;
    final gifts = SahabaQuestions.gifts;
    final unlocked = min(p.correct, gifts.length);
    final ar = context.isAr;
    final complete = unlocked >= gifts.length;
    return [
      _box(
        hp,
        26,
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SectionTitle(
              title: l10n.sahabaMedalsTitle,
              trailing: Pill(text: '${qNum(unlocked, ar)}/${qNum(gifts.length, ar)}', color: Qz.goldDeep),
            ),
            const SizedBox(height: 10),
            ClipRRect(
              borderRadius: BorderRadius.circular(6),
              child: TweenAnimationBuilder<double>(
                tween: Tween<double>(begin: 0, end: unlocked / gifts.length),
                duration: const Duration(milliseconds: 900),
                curve: Curves.easeOutCubic,
                builder: (_, v, __) => LinearProgressIndicator(
                  value: v,
                  minHeight: 7,
                  color: Qz.gold,
                  backgroundColor: cs.outlineVariant.withValues(alpha: 0.5),
                ),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              complete ? l10n.sahabaAllMedalsCollected : l10n.sahabaNextMedalHint,
              style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5),
            ),
          ],
        ),
      ),
      SliverPadding(
        padding: EdgeInsetsDirectional.fromSTEB(hp, 12, hp, 0),
        sliver: SliverGrid(
          gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(maxCrossAxisExtent: 92, mainAxisSpacing: 10, crossAxisSpacing: 10),
          delegate: SliverChildBuilderDelegate(
            (ctx, i) {
              final open = i < unlocked;
              final latest = open && i == unlocked - 1;
              return Pressable(
                onTap: () {
                  HapticFeedback.selectionClick();
                  if (open) {
                    showGiftSheet(context, gift: gifts[i], number: i + 1, total: gifts.length);
                  } else {
                    ScaffoldMessenger.of(context)
                      ..hideCurrentSnackBar()
                      ..showSnackBar(SnackBar(
                        behavior: SnackBarBehavior.floating,
                        content: Text(l10n.sahabaLockedMedalSnack(qNum(i + 1 - p.correct, ar))),
                      ));
                  }
                },
                child: Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    gradient: open
                        ? LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Qz.gold.withValues(alpha: 0.22), cs.primary.withValues(alpha: 0.10)])
                        : null,
                    color: open ? null : cs.surfaceContainerHighest.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: latest ? Qz.gold : (open ? Qz.gold.withValues(alpha: 0.5) : cs.outlineVariant.withValues(alpha: 0.4)),
                      width: latest ? 2.2 : 1.3,
                    ),
                    boxShadow: latest ? [BoxShadow(color: Qz.gold.withValues(alpha: 0.35), blurRadius: 14)] : const [],
                  ),
                  child: open
                      ? Text(gifts[i].emoji, style: const TextStyle(fontSize: 34))
                      : Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.lock_rounded, size: 22, color: cs.onSurfaceVariant.withValues(alpha: 0.5)),
                            const SizedBox(height: 2),
                            Text(qNum(i + 1, ar), style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant.withValues(alpha: 0.6), fontWeight: FontWeight.w700)),
                          ],
                        ),
                ),
              );
            },
            childCount: gifts.length,
          ),
        ),
      ),
    ];
  }
}
