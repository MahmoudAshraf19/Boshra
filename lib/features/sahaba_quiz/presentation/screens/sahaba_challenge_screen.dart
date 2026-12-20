import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:boshra/l10n/app_localizations.dart';
import 'package:boshra/features/quran/data/quran_i18n.dart';
import '../../data/sahaba_challenge_store.dart';
import '../../data/sahaba_questions.dart';
import '../../data/sahaba_quiz_store.dart';
import '../widgets/quiz_ui.dart';

class _Toast {
  final String emoji, text;
  final Color color;
  const _Toast(this.emoji, this.text, this.color);
}

/// Daily 10 (same questions for everyone, one attempt) + survival (3 lives).
class SahabaChallengeScreen extends StatefulWidget {
  const SahabaChallengeScreen({super.key});
  @override
  State<SahabaChallengeScreen> createState() => _State();
}

class _State extends State<SahabaChallengeScreen> with TickerProviderStateMixin {
  static const _seconds = 20;
  ChallengeState? s;
  QuizProgress? quiz;
  List<SahabaQuestion> pool = [];
  SahabaQuestion? q;
  List<int> order = [], hidden = [];
  int i = 0, lives = 3, score = 0, row = 0;
  int? picked; // real option index, -1 = time out
  bool daily = false;
  Timer? timer;
  DateTime end = DateTime.now();

  // presentation-only state
  bool _finished = false;
  int _countdown = 0; // 3..1 before a run starts, 0 = not counting
  int _maxRow = 0, _prevBest = 0, _lastLevel = 0, _stageReached = 1, _confetti = 0;
  double _frozen = 0;
  bool _fxGood = true;
  _Toast? _toast;
  Timer? _cdTimer, _toastTimer;
  late final AnimationController _tc = AnimationController(vsync: this, duration: const Duration(seconds: _seconds));
  late final AnimationController _fx = AnimationController(vsync: this, duration: const Duration(milliseconds: 560));

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    timer?.cancel();
    _cdTimer?.cancel();
    _toastTimer?.cancel();
    _tc.dispose();
    _fx.dispose();
    super.dispose();
  }

  Future<void> _load() async {
    final a = await SahabaChallengeStore.load();
    final b = await SahabaQuizStore.load();
    if (mounted) setState(() { s = a; quiz = b; });
  }

  // ------------------------------------------------------------------ game logic

  void _start(bool isDaily) {
    daily = isDaily;
    final all = [...SahabaQuestions.all]..shuffle(Random(isDaily ? s!.day * 7919 : null));
    if (isDaily) {
      pool = all.take(SahabaChallengeStore.dailyCount).toList();
      i = s!.marks.length;
      score = '1'.allMatches(s!.marks).length;
    } else {
      // Don't reveal today's question; ramp from easy to hard.
      final todayId = SahabaQuestions.forDay(quiz!.today, quiz!.userSeed).id;
      all.removeWhere((e) => e.id == todayId);
      pool = [for (var l = 1; l <= 3; l++) ...all.where((e) => e.level == l).take(l == 3 ? all.length : 7)];
      i = 0;
      score = 0;
    }
    lives = 3;
    row = 0;
    _maxRow = 0;
    _prevBest = s!.best;
    _lastLevel = 0;
    _stageReached = 1;
    _finished = false;
    _begin();
  }

  /// Short 3-2-1 before the clock starts. Nothing is saved until the first question is shown.
  void _begin() {
    _cdTimer?.cancel();
    setState(() => _countdown = 3);
    HapticFeedback.selectionClick();
    _cdTimer = Timer.periodic(const Duration(milliseconds: 750), (t) {
      if (!mounted) {
        t.cancel();
        return;
      }
      if (_countdown <= 1) {
        t.cancel();
        setState(() => _countdown = 0);
        _next();
      } else {
        setState(() => _countdown--);
        HapticFeedback.selectionClick();
      }
    });
  }

  void _next() {
    timer?.cancel();
    if (i >= pool.length || (!daily && lives <= 0)) {
      _tc.stop();
      final win = daily ? score >= 7 : (score > _prevBest && score > 0);
      setState(() {
        q = null;
        _finished = true;
        if (win) _confetti++;
      });
      return;
    }
    // Quitting mid-question counts as wrong: save that before showing it.
    if (daily) {
      s!.marks = '${s!.marks.substring(0, i)}0';
      SahabaChallengeStore.save(s!);
    }
    final nq = pool[i];
    if (!daily && _lastLevel != 0 && nq.level > _lastLevel) {
      _showToast(_Toast('📈', AppLocalizations.of(context)!.sahabaDiffUpToast(Qz.levelLabel(context, nq.level)), Qz.level(nq.level)));
    }
    _lastLevel = nq.level;
    if (nq.level > _stageReached) _stageReached = nq.level;
    setState(() {
      q = nq;
      order = [0, 1, 2, 3]..shuffle();
      hidden = [];
      picked = null;
      end = DateTime.now().add(const Duration(seconds: _seconds));
    });
    _tc.forward(from: 0);
    // Deadline based, so backgrounding the app does not pause the clock.
    timer = Timer.periodic(const Duration(milliseconds: 250), (_) {
      if (DateTime.now().isAfter(end)) _answer(-1);
    });
  }

  double _frac() =>
      picked != null ? _frozen : max(0, end.difference(DateTime.now()).inMilliseconds) / (_seconds * 1000);

  int _secs() => (_frac() * _seconds).ceil();

  void _answer(int real) {
    if (picked != null || q == null) return;
    timer?.cancel();
    _frozen = real == -1 ? 0 : _frac();
    _tc.stop();
    final ok = real == q!.answer;
    ok ? HapticFeedback.mediumImpact() : HapticFeedback.heavyImpact();
    var comboJustHit = false;
    setState(() {
      picked = real;
      if (ok) {
        score++;
        row++;
        if (row > _maxRow) _maxRow = row;
        if (row >= 5) {
          if (row == 5) comboJustHit = true;
          s!.combo = true;
        }
      } else {
        row = 0;
        lives--;
      }
      if (daily) s!.marks = '${s!.marks.substring(0, i)}${ok ? 1 : 0}';
      if (!daily && score > s!.best) s!.best = score;
      _fxGood = ok;
    });
    _fx.forward(from: 0);
    if (ok) {
      final l10n = AppLocalizations.of(context)!;
      if (comboJustHit) {
        _confetti++;
        _showToast(_Toast('⚡', l10n.sahabaCombo5Toast, Qz.gold));
      } else if (row == 3) {
        _showToast(_Toast('🔥', l10n.sahabaOnFire3Toast, Qz.warn));
      } else if (row == 7 || row == 10) {
        _showToast(_Toast('🚀', l10n.sahabaInARowToast(qNum(row, context.isAr)), Qz.sky));
      }
    }
    SahabaChallengeStore.save(s!);
  }

  void _showToast(_Toast t) {
    _toastTimer?.cancel();
    if (mounted) setState(() => _toast = t);
    _toastTimer = Timer(const Duration(milliseconds: 1900), () {
      if (mounted) setState(() => _toast = null);
    });
  }

  void _useFifty() {
    if (s!.fifty <= 0 || hidden.isNotEmpty || picked != null) return;
    HapticFeedback.selectionClick();
    setState(() {
      s!.fifty--;
      hidden = ([0, 1, 2, 3]..remove(q!.answer)..shuffle()).take(2).toList();
    });
    SahabaChallengeStore.save(s!);
  }

  void _useSkip() {
    if (daily || s!.skip <= 0 || picked != null) return;
    HapticFeedback.selectionClick();
    s!.skip--;
    SahabaChallengeStore.save(s!);
    i++;
    _next();
  }

  Future<void> _claim() async {
    if (s!.chestClaimed) return;
    var big = 1;
    setState(() {
      s!.chestStreak = s!.liveStreak + 1;
      s!.lastChest = s!.day;
      // Every 7th day in a row gives a bigger chest.
      big = s!.chestStreak % 7 == 0 ? 3 : 1;
      s!.fifty += 2 * big;
      s!.skip += big;
    });
    await SahabaChallengeStore.save(s!);
    if (!mounted) return;
    HapticFeedback.mediumImpact();
    await showDialog<void>(
      context: context,
      builder: (_) => _ChestDialog(fifty: 2 * big, skip: big, streak: s!.chestStreak, big: big > 1),
    );
  }

  void _toLobby() {
    timer?.cancel();
    _cdTimer?.cancel();
    _toastTimer?.cancel();
    _tc.stop();
    setState(() {
      q = null;
      picked = null;
      _countdown = 0;
      _finished = false;
      _toast = null;
    });
  }

  Future<void> _confirmExit() async {
    if (_countdown > 0 || picked != null) {
      _toLobby();
      return;
    }
    final yes = await showDialog<bool>(
      context: context,
      builder: (ctx) {
        final l10n = AppLocalizations.of(ctx)!;
        return AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
          title: Text(l10n.sahabaLeaveTitle, style: const TextStyle(fontWeight: FontWeight.w900)),
          content: Text(
            daily ? l10n.sahabaLeaveDailyBody : l10n.sahabaLeaveSurvivalBody,
            style: const TextStyle(height: 1.6),
          ),
          actions: [
            TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l10n.sahabaKeepPlaying)),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Qz.bad),
              onPressed: () => Navigator.pop(ctx, true),
              child: Text(l10n.sahabaLeaveBtn),
            ),
          ],
        );
      },
    );
    if (yes == true && mounted) _toLobby();
  }

  Future<void> _copyResult() async {
    final l10n = AppLocalizations.of(context)!;
    final st = s!;
    final squares = st.marks.split('').map((m) => m == '1' ? '🟩' : '🟥').join();
    await Clipboard.setData(ClipboardData(
        text: '${l10n.sahabaTitle} #${st.day}: ${st.dailyTenCorrect}/10\n$squares'));
    if (!mounted) return;
    HapticFeedback.selectionClick();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(behavior: SnackBarBehavior.floating, content: Text(l10n.copiedToClipboard)));
  }

  // ------------------------------------------------------------------ build

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final inGame = _countdown > 0 || q != null;
    final Widget body;
    if (s == null) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_countdown > 0) {
      body = _countdownView(cs);
    } else if (q != null) {
      body = _game(cs);
    } else {
      body = Align(
        alignment: Alignment.topCenter,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
            children: _finished ? _results(cs) : _lobby(cs),
          ),
        ),
      );
    }
    return PopScope(
      canPop: !inGame,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) _confirmExit();
      },
      child: Scaffold(
        appBar: inGame
            ? null
            : AppBar(
                centerTitle: true,
                scrolledUnderElevation: 0,
                title: Text(AppLocalizations.of(context)!.sahabaArenaTitle, style: const TextStyle(fontWeight: FontWeight.w800)),
              ),
        body: _countdown > 0 ? body : SafeArea(child: body),
      ),
    );
  }

  // ------------------------------------------------------------------ lobby

  Widget _inv(String emoji, String text) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
        child: Text('$emoji $text', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13)),
      );

  List<Widget> _lobby(ColorScheme cs) {
    final l10n = AppLocalizations.of(context)!;
    final st = s!;
    final ar = context.isAr;
    final done = st.dailyTenDone;
    final started = st.marks.isNotEmpty;
    final right = st.dailyTenCorrect;
    final colors = Qz.hero(cs);
    final marksStates = [
      for (var k = 0; k < SahabaChallengeStore.dailyCount; k++)
        k < st.marks.length ? (st.marks[k] == '1' ? 1 : 2) : 0
    ];
    final quests = [
      (l10n.sahabaQuestAnswerToday, quiz!.dailyDone, '🎯'),
      (l10n.sahabaQuestFinishDaily10, done, '🌍'),
      (l10n.sahabaQuest5InRow, st.combo, '⚡'),
    ];
    final doneCount = quests.where((e) => e.$2).length;
    final allDone = doneCount == quests.length;
    final live = st.liveStreak;
    final weekProgress = live == 0 ? 0 : (live % 7 == 0 ? 7 : live % 7);

    return [
      // ---- arena header
      FadeSlideIn(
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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 60,
                          height: 60,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(shape: BoxShape.circle, color: Qz.gold.withValues(alpha: 0.2), border: Border.all(color: Qz.gold, width: 2)),
                          child: const Text('⚔️', style: TextStyle(fontSize: 30)),
                        ),
                        const SizedBox(width: 14),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(l10n.sahabaArenaTitle,
                                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900)),
                              const SizedBox(height: 2),
                              Text(l10n.sahabaArenaSubtitle,
                                  style: TextStyle(color: Colors.white.withValues(alpha: 0.78), fontSize: 13, height: 1.4)),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Wrap(
                      spacing: 8,
                      runSpacing: 8,
                      children: [
                        _inv('🏆', l10n.sahabaBestLabel(qNum(st.best, ar))),
                        _inv('✂️', '50:50 ×${qNum(st.fifty, ar)}'),
                        _inv('⏭️', '${l10n.sahabaSkipWord} ×${qNum(st.skip, ar)}'),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 16),

      // ---- daily 10
      FadeSlideIn(
        delay: const Duration(milliseconds: 100),
        child: SoftCard(
          color: cs.surface,
          padding: const EdgeInsets.all(18),
          radius: 26,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const Text('🌍', style: TextStyle(fontSize: 26)),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.sahabaDaily10Title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                        Text(l10n.sahabaDaily10Sub,
                            style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5)),
                      ],
                    ),
                  ),
                  if (done) Pill(text: '${qNum(right, ar)}/${qNum(10, ar)}', color: right >= 7 ? Qz.good : Qz.warn, filled: true),
                ],
              ),
              const SizedBox(height: 14),
              SegmentBar(states: marksStates),
              const SizedBox(height: 14),
              if (!done) ...[
                FilledButton.icon(
                  style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  onPressed: () => _start(true),
                  icon: Icon(started ? Icons.play_arrow_rounded : Icons.flag_rounded),
                  label: Text(
                    started
                        ? l10n.sahabaContinueChallenge(qNum(st.marks.length, ar), qNum(10, ar))
                        : l10n.sahabaStartChallengeBtn,
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15.5),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  l10n.sahabaDaily10Rule,
                  textAlign: TextAlign.center,
                  style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12),
                ),
              ] else ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(l10n.sahabaNextChallengeIn, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
                    MidnightCountdown(style: TextStyle(color: cs.primary, fontWeight: FontWeight.w900, fontSize: 15)),
                  ],
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 12), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                  icon: const Icon(Icons.ios_share_rounded, size: 19),
                  label: Text(l10n.sahabaCopyChallengeFriends),
                  onPressed: _copyResult,
                ),
              ],
            ],
          ),
        ),
      ),
      const SizedBox(height: 14),

      // ---- survival
      FadeSlideIn(
        delay: const Duration(milliseconds: 180),
        child: Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(26),
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Qz.bad.withValues(alpha: 0.18), Qz.bad.withValues(alpha: 0.05)]),
            border: Border.all(color: Qz.bad.withValues(alpha: 0.4)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const LivesRow(lives: 3),
                  const Spacer(),
                  Pill(text: l10n.sahabaBestLabel(qNum(st.best, ar)), emoji: '🏆', color: Qz.goldDeep),
                ],
              ),
              const SizedBox(height: 10),
              Text(l10n.sahabaSurvivalTitle, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
              const SizedBox(height: 3),
              Text(
                l10n.sahabaSurvivalDesc,
                style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13, height: 1.5),
              ),
              const SizedBox(height: 14),
              FilledButton.icon(
                style: FilledButton.styleFrom(
                    backgroundColor: Qz.bad, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                onPressed: () => _start(false),
                icon: const Icon(Icons.local_fire_department_rounded),
                label: Text(l10n.sahabaStartSurvivalBtn, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15.5)),
              ),
            ],
          ),
        ),
      ),
      const SizedBox(height: 20),

      // ---- quests + chest
      FadeSlideIn(
        delay: const Duration(milliseconds: 260),
        child: SoftCard(
          color: cs.surface,
          padding: const EdgeInsets.all(18),
          radius: 26,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  SizedBox(
                    width: 52,
                    height: 52,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        TweenAnimationBuilder<double>(
                          tween: Tween<double>(begin: 0, end: doneCount / quests.length),
                          duration: const Duration(milliseconds: 800),
                          curve: Curves.easeOutCubic,
                          builder: (_, v, __) => CustomPaint(
                            size: const Size.square(52),
                            painter: RingPainter(v, cs.outlineVariant.withValues(alpha: 0.5), Qz.good, 6),
                          ),
                        ),
                        Text('${qNum(doneCount, ar)}/${qNum(quests.length, ar)}', style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 13)),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(l10n.sahabaDailyQuestsTitle, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                        Text(l10n.sahabaDailyQuestsSub,
                            style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5)),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              for (final e in quests)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 6),
                  child: Row(
                    children: [
                      AnimatedSwitcher(
                        duration: const Duration(milliseconds: 350),
                        transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
                        child: Icon(e.$2 ? Icons.check_circle_rounded : Icons.radio_button_unchecked_rounded,
                            key: ValueKey(e.$2), color: e.$2 ? Qz.good : cs.outline, size: 26),
                      ),
                      const SizedBox(width: 12),
                      Text(e.$3, style: const TextStyle(fontSize: 17)),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(e.$1,
                            style: TextStyle(
                                fontSize: 14.5,
                                fontWeight: FontWeight.w700,
                                color: e.$2 ? cs.onSurfaceVariant : cs.onSurface,
                                decoration: e.$2 ? TextDecoration.lineThrough : null)),
                      ),
                    ],
                  ),
                ),
              const Divider(height: 24),
              Row(
                children: [
                  Text(l10n.sahabaChestStreak, style: const TextStyle(fontWeight: FontWeight.w800)),
                  const Spacer(),
                  Text(l10n.sahabaChestWeekHint(qNum(weekProgress, ar)),
                      style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  for (var d = 1; d <= 7; d++)
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 3),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 350),
                          height: 34,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: d <= weekProgress ? Qz.gold : cs.surfaceContainerHighest.withValues(alpha: 0.6),
                            border: Border.all(color: d == 7 ? Qz.goldDeep : Colors.transparent, width: 1.5),
                          ),
                          child: d == 7
                              ? const Text('🎁', style: TextStyle(fontSize: 16))
                              : (d <= weekProgress
                                  ? const Icon(Icons.check_rounded, size: 18, color: Colors.black87)
                                  : Text(qNum(d, ar), style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant, fontWeight: FontWeight.w700))),
                        ),
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 14),
              _ChestGlow(
                active: allDone && !st.chestClaimed,
                child: FilledButton.icon(
                  style: FilledButton.styleFrom(
                    backgroundColor: Qz.gold,
                    foregroundColor: Colors.black,
                    disabledBackgroundColor: cs.surfaceContainerHighest,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  ),
                  onPressed: allDone && !st.chestClaimed ? _claim : null,
                  icon: Icon(st.chestClaimed ? Icons.check_circle_rounded : Icons.card_giftcard_rounded),
                  label: Text(
                    st.chestClaimed
                        ? l10n.sahabaChestOpenedToday
                        : (allDone ? l10n.sahabaOpenChestBtn : l10n.sahabaFinishQuestsChest),
                    style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    ];
  }

  // ------------------------------------------------------------------ countdown

  Widget _countdownView(ColorScheme cs) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final colors = Qz.hero(cs);
    return Container(
      decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors)),
      child: Stack(
        children: [
          const PatternLayer(alpha: 0.06),
          Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(daily ? '🌍 ${l10n.sahabaDaily10Title}' : '❤️ ${l10n.sahabaSurvivalTitle}',
                    style: const TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.w900)),
                const SizedBox(height: 6),
                Text(l10n.sahabaGetReady, style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 15)),
                const SizedBox(height: 18),
                SizedBox(
                  height: 150,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 420),
                    transitionBuilder: (c, a) => ScaleTransition(
                      scale: Tween<double>(begin: 1.8, end: 1).animate(CurvedAnimation(parent: a, curve: Curves.easeOutBack)),
                      child: FadeTransition(opacity: a, child: c),
                    ),
                    child: Text(qNum(_countdown, ar),
                        key: ValueKey(_countdown),
                        style: const TextStyle(color: Qz.gold, fontSize: 120, fontWeight: FontWeight.w900, height: 1.1)),
                  ),
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  alignment: WrapAlignment.center,
                  children: [
                    _inv('⏱️', l10n.sahabaSecondsShort(qNum(_seconds, ar))),
                    _inv('✂️', '50:50 ×${qNum(s!.fifty, ar)}'),
                    if (!daily) _inv('⏭️', '${l10n.sahabaSkipWord} ×${qNum(s!.skip, ar)}'),
                  ],
                ),
                const SizedBox(height: 22),
                TextButton(
                  onPressed: _toLobby,
                  child: Text(l10n.cancel, style: TextStyle(color: Colors.white.withValues(alpha: 0.8))),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ------------------------------------------------------------------ game

  Widget _game(ColorScheme cs) {
    final l10n = AppLocalizations.of(context)!;
    final qq = q!;
    final ar = context.isAr;
    final answered = picked != null;
    final over = i + 1 >= pool.length || (!daily && lives <= 0);
    final ok = answered && picked == qq.answer;
    final timedOut = picked == -1;
    final colors = Qz.hero(cs);

    final segStates = daily
        ? [
            for (var k = 0; k < pool.length; k++)
              k < i
                  ? (k < s!.marks.length && s!.marks[k] == '1' ? 1 : 2)
                  : (k == i ? (answered ? (ok ? 1 : 2) : 3) : 0)
          ]
        : const <int>[];

    return Stack(
      children: [
        AnimatedBuilder(
          animation: _fx,
          child: Column(
            children: [
              // top bar
              Padding(
                padding: const EdgeInsetsDirectional.fromSTEB(4, 6, 14, 0),
                child: Row(
                  children: [
                    IconButton(onPressed: _confirmExit, icon: const Icon(Icons.close_rounded)),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(daily ? l10n.sahabaDaily10Title : l10n.sahabaSurvivalTitle,
                              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                          Text(
                            daily
                                ? l10n.sahabaQuestionNumOf(qNum(i + 1, ar), qNum(pool.length, ar))
                                : l10n.sahabaQuestionNum(qNum(i + 1, ar)),
                            style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 7),
                      decoration: BoxDecoration(color: Qz.good.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(20)),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.check_circle_rounded, size: 17, color: Qz.good),
                          const SizedBox(width: 5),
                          AnimatedCount(value: score, style: const TextStyle(color: Qz.good, fontWeight: FontWeight.w900, fontSize: 15)),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    TimerRing(repaint: _tc, fraction: _frac, seconds: _secs),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
                child: daily
                    ? Row(
                        children: [
                          Expanded(child: SegmentBar(states: segStates)),
                          if (row >= 2) ...[const SizedBox(width: 10), PopBadge(text: '🔥 ×${qNum(row, ar)}', color: Qz.warn)],
                        ],
                      )
                    : Row(
                        children: [
                          LivesRow(lives: max(0, lives)),
                          const Spacer(),
                          if (row >= 2) ...[PopBadge(text: '🔥 ×${qNum(row, ar)}', color: Qz.warn), const SizedBox(width: 8)],
                          DifficultyChip(level: qq.level),
                        ],
                      ),
              ),
              Expanded(
                child: Align(
                  alignment: Alignment.topCenter,
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 620),
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(16, 14, 16, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          FadeSlideIn(
                            key: ValueKey('qc$i'),
                            child: Container(
                              margin: const EdgeInsets.only(bottom: 14),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(24),
                                gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: colors),
                                boxShadow: [BoxShadow(color: colors.first.withValues(alpha: 0.3), blurRadius: 16, offset: const Offset(0, 8))],
                              ),
                              clipBehavior: Clip.antiAlias,
                              child: Stack(
                                children: [
                                  const PatternLayer(alpha: 0.06),
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(18, 20, 18, 22),
                                    child: Text(context.qt(qq.qAr, qq.qEn),
                                        style: const TextStyle(color: Colors.white, fontSize: 20.5, fontWeight: FontWeight.w800, height: 1.6)),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          for (var k = 0; k < 4; k++)
                            FadeSlideIn(
                              key: ValueKey('o$i-$k'),
                              delay: Duration(milliseconds: 110 + 60 * k),
                              child: Collapsible(
                                hidden: hidden.contains(order[k]),
                                child: QuizOption(
                                  letter: Qz.letter(context, k),
                                  text: context.qt(qq.ar[order[k]], qq.en[order[k]]),
                                  state: !answered
                                      ? OptionState.idle
                                      : (order[k] == qq.answer ? OptionState.correct : (order[k] == picked ? OptionState.wrong : OptionState.dimmed)),
                                  onTap: answered ? null : () => _answer(order[k]),
                                ),
                              ),
                            ),
                          AnimatedSize(
                            duration: const Duration(milliseconds: 320),
                            curve: Curves.easeOutCubic,
                            alignment: Alignment.topCenter,
                            child: answered ? _feedback(cs, qq, ok, timedOut) : const SizedBox(width: double.infinity),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              _dock(cs, answered, over),
            ],
          ),
          builder: (_, child) {
            final dx = (!_fxGood && _fx.isAnimating) ? sin(_fx.value * pi * 6) * 7 * (1 - _fx.value) : 0.0;
            return Transform.translate(offset: Offset(dx, 0), child: child);
          },
        ),
        // colour flash (green on correct, red on wrong)
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _fx,
              builder: (_, __) => ColoredBox(color: (_fxGood ? Qz.good : Qz.bad).withValues(alpha: max(0.0, 0.16 * sin(_fx.value * pi)))),
            ),
          ),
        ),
        if (_confetti > 0) ConfettiBurst(key: ValueKey('cf$_confetti'), origin: const Alignment(0, -0.6)),
        Positioned(
          top: 74,
          left: 0,
          right: 0,
          child: IgnorePointer(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 340),
              transitionBuilder: (c, a) => FadeTransition(
                opacity: a,
                child: ScaleTransition(scale: CurvedAnimation(parent: a, curve: Curves.elasticOut), child: c),
              ),
              child: _toast == null
                  ? const SizedBox.shrink(key: ValueKey('none'))
                  : Center(
                      key: ValueKey(_toast!.text),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [_toast!.color, _toast!.color.withValues(alpha: 0.8)]),
                          borderRadius: BorderRadius.circular(26),
                          boxShadow: [BoxShadow(color: _toast!.color.withValues(alpha: 0.5), blurRadius: 18)],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(_toast!.emoji, style: const TextStyle(fontSize: 20)),
                            const SizedBox(width: 8),
                            Text(_toast!.text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 15)),
                          ],
                        ),
                      ),
                    ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _feedback(ColorScheme cs, SahabaQuestion qq, bool ok, bool timedOut) {
    final l10n = AppLocalizations.of(context)!;
    final tone = ok ? Qz.good : (timedOut ? Qz.warn : Qz.bad);
    final title = ok
        ? l10n.sahabaCorrectExcl
        : (timedOut ? l10n.sahabaTimeIsUpExcl : l10n.sahabaWrongAnswer);
    return FadeSlideIn(
      child: Padding(
        padding: const EdgeInsets.only(top: 6),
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
                  Text(ok ? '🎉' : (timedOut ? '⏰' : '💭'), style: const TextStyle(fontSize: 26)),
                  const SizedBox(width: 12),
                  Expanded(child: Text(title, style: TextStyle(color: tone, fontWeight: FontWeight.w900, fontSize: 17))),
                  if (!ok && !daily) const Text('−1 ❤️', style: TextStyle(fontWeight: FontWeight.w900, fontSize: 15)),
                  if (ok && row >= 2) PopBadge(text: '🔥 ×${qNum(row, context.isAr)}', color: Qz.warn),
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
                  const Text('📖', style: TextStyle(fontSize: 21)),
                  const SizedBox(width: 10),
                  Expanded(child: Text(context.qt(qq.expAr, qq.expEn), style: const TextStyle(height: 1.65, fontSize: 14.5))),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _dock(ColorScheme cs, bool answered, bool over) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
      decoration: BoxDecoration(
        color: cs.surface,
        border: Border(top: BorderSide(color: cs.outlineVariant.withValues(alpha: 0.5))),
      ),
      child: Align(
        alignment: Alignment.topCenter,
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 620),
          child: answered
              ? SizedBox(
                  width: double.infinity,
                  child: FilledButton.icon(
                    style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                    onPressed: () {
                      i++;
                      _next();
                    },
                    icon: Icon(over ? Icons.emoji_events_rounded : Icons.arrow_forward_rounded),
                    label: Text(over ? l10n.sahabaResultsBtn : l10n.hifzNextBtn,
                        style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 16)),
                  ),
                )
              : Row(
                  children: [
                    Expanded(
                      child: _Lifeline(
                        emoji: '✂️',
                        label: '50:50',
                        count: qNum(s!.fifty, ar),
                        enabled: s!.fifty > 0 && hidden.isEmpty,
                        onTap: _useFifty,
                      ),
                    ),
                    if (!daily) ...[
                      const SizedBox(width: 10),
                      Expanded(
                        child: _Lifeline(
                          emoji: '⏭️',
                          label: l10n.sahabaSkipWord,
                          count: qNum(s!.skip, ar),
                          enabled: s!.skip > 0,
                          onTap: _useSkip,
                        ),
                      ),
                    ],
                  ],
                ),
        ),
      ),
    );
  }

  // ------------------------------------------------------------------ results

  List<Widget> _results(ColorScheme cs) {
    final l10n = AppLocalizations.of(context)!;
    final ar = context.isAr;
    final st = s!;
    final colors = Qz.hero(cs);
    final record = !daily && score > _prevBest && score > 0;
    final ringProgress = daily ? score / max(1, pool.length) : (score == 0 ? 0.0 : min(1.0, score / max(1, st.best)));

    String grade, emoji;
    if (daily) {
      if (score >= 10) {
        grade = l10n.sahabaGradePerfect;
        emoji = '🏆';
      } else if (score >= 8) {
        grade = l10n.sahabaGradeExcellent;
        emoji = '🌟';
      } else if (score >= 5) {
        grade = l10n.sahabaGradeGood;
        emoji = '👏';
      } else {
        grade = l10n.sahabaGradeTomorrow;
        emoji = '🌿';
      }
    } else if (record) {
      grade = l10n.sahabaGradeNewRecord;
      emoji = '🏅';
    } else if (score >= 15) {
      grade = l10n.sahabaGradeChampion;
      emoji = '👑';
    } else if (score >= 8) {
      grade = l10n.sahabaGradeWarrior;
      emoji = '⚔️';
    } else {
      grade = l10n.sahabaGradeGoodStart;
      emoji = '🌱';
    }

    Widget stat(String e, String value, String label) => Expanded(
          child: SoftCard(
            color: cs.surface,
            radius: 20,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 6),
            child: Column(
              children: [
                Text(e, style: const TextStyle(fontSize: 22)),
                const SizedBox(height: 4),
                Text(value, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 18)),
                Text(label, textAlign: TextAlign.center, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 11.5)),
              ],
            ),
          ),
        );

    return [
      Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors),
              boxShadow: [BoxShadow(color: colors.first.withValues(alpha: 0.35), blurRadius: 24, offset: const Offset(0, 12))],
            ),
            clipBehavior: Clip.antiAlias,
            child: Stack(
              children: [
                const PatternLayer(),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 26, 20, 24),
                  child: Column(
                    children: [
                      Text(daily ? l10n.sahabaDaily10ResultTitle : l10n.sahabaSurvivalOverTitle,
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontWeight: FontWeight.w700, fontSize: 14)),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: 168,
                        height: 168,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            TweenAnimationBuilder<double>(
                              tween: Tween<double>(begin: 0, end: ringProgress.clamp(0.0, 1.0).toDouble()),
                              duration: const Duration(milliseconds: 1400),
                              curve: Curves.easeOutCubic,
                              builder: (_, v, __) => CustomPaint(
                                size: const Size.square(168),
                                painter: RingPainter(v, Colors.white.withValues(alpha: 0.16), Qz.gold, 13),
                              ),
                            ),
                            Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Text(emoji, style: const TextStyle(fontSize: 30)),
                                daily
                                    ? Directionality(
                                        textDirection: TextDirection.ltr,
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment: CrossAxisAlignment.baseline,
                                          textBaseline: TextBaseline.alphabetic,
                                          children: [
                                            AnimatedCount(value: score, style: const TextStyle(color: Colors.white, fontSize: 44, fontWeight: FontWeight.w900)),
                                            Text('/${qNum(pool.length, ar)}',
                                                style: TextStyle(color: Colors.white.withValues(alpha: 0.7), fontSize: 20, fontWeight: FontWeight.w800)),
                                          ],
                                        ),
                                      )
                                    : AnimatedCount(value: score, style: const TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w900)),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(grade, textAlign: TextAlign.center, style: const TextStyle(color: Qz.gold, fontSize: 24, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          if (record) Pill(text: l10n.sahabaPersonalBestBadge, emoji: '🏆', color: Qz.gold, filled: true),
                          if (st.combo) Pill(text: l10n.sahabaCombo5TodayBadge, emoji: '⚡', color: Qz.gold),
                        ],
                      ),
                      if (daily) ...[
                        const SizedBox(height: 16),
                        SegmentBar(states: [
                          for (var k = 0; k < pool.length; k++) k < st.marks.length ? (st.marks[k] == '1' ? 1 : 2) : 0
                        ]),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (_confetti > 0) ConfettiBurst(key: ValueKey('rcf$_confetti'), origin: const Alignment(0, -0.5)),
        ],
      ),
      const SizedBox(height: 14),
      FadeSlideIn(
        delay: const Duration(milliseconds: 250),
        child: Row(
          children: daily
              ? [
                  stat('✅', qNum(score, ar), l10n.sahabaStatCorrect),
                  const SizedBox(width: 10),
                  stat('❌', qNum(pool.length - score, ar), l10n.sahabaStatWrong),
                  const SizedBox(width: 10),
                  stat('🔥', qNum(_maxRow, ar), l10n.tasbihBestStreak),
                ]
              : [
                  stat('🏆', qNum(st.best, ar), l10n.sahabaStatYourBest),
                  const SizedBox(width: 10),
                  stat('🔥', qNum(_maxRow, ar), l10n.tasbihBestStreak),
                  const SizedBox(width: 10),
                  stat(_stageReached == 1 ? '🌱' : (_stageReached == 2 ? '⚔️' : '👑'), Qz.levelLabel(context, _stageReached), l10n.sahabaStatTopStage),
                ],
        ),
      ),
      const SizedBox(height: 18),
      if (daily) ...[
        FilledButton.icon(
          style: FilledButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
          onPressed: _copyResult,
          icon: const Icon(Icons.ios_share_rounded),
          label: Text(l10n.sahabaCopyChallengeFriends, style: const TextStyle(fontWeight: FontWeight.w900)),
        ),
        const SizedBox(height: 10),
      ] else ...[
        FilledButton.icon(
          style: FilledButton.styleFrom(
              backgroundColor: Qz.bad, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 15), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
          onPressed: () => _start(false),
          icon: const Icon(Icons.replay_rounded),
          label: Text(l10n.sahabaPlayAgainBtn, style: const TextStyle(fontWeight: FontWeight.w900)),
        ),
        const SizedBox(height: 10),
      ],
      OutlinedButton(
        style: OutlinedButton.styleFrom(padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
        onPressed: _toLobby,
        child: Text(l10n.sahabaBackToArena, style: const TextStyle(fontWeight: FontWeight.w800)),
      ),
      if (daily)
        Padding(
          padding: const EdgeInsets.only(top: 14),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(l10n.sahabaNextChallengeIn, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
              MidnightCountdown(style: TextStyle(color: cs.primary, fontWeight: FontWeight.w900, fontSize: 15)),
            ],
          ),
        ),
      const SizedBox(height: 4),
    ];
  }
}

// ====================================================================== small parts

class _Lifeline extends StatelessWidget {
  final String emoji, label, count;
  final bool enabled;
  final VoidCallback onTap;
  const _Lifeline({required this.emoji, required this.label, required this.count, required this.enabled, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Pressable(
      onTap: enabled ? onTap : null,
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 200),
        opacity: enabled ? 1 : 0.42,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 12),
          decoration: BoxDecoration(
            color: cs.primary.withValues(alpha: 0.10),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: cs.primary.withValues(alpha: 0.35)),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 18)),
              const SizedBox(width: 8),
              Flexible(child: Text(label, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15))),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(color: cs.primary, borderRadius: BorderRadius.circular(10)),
                child: Text(count, style: TextStyle(color: cs.onPrimary, fontWeight: FontWeight.w900, fontSize: 12.5)),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Soft pulsing halo around the chest button once it is ready to open.
class _ChestGlow extends StatefulWidget {
  final bool active;
  final Widget child;
  const _ChestGlow({required this.active, required this.child});

  @override
  State<_ChestGlow> createState() => _ChestGlowState();
}

class _ChestGlowState extends State<_ChestGlow> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1000));

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(_ChestGlow old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    if (widget.active) {
      if (!_c.isAnimating) _c.repeat(reverse: true);
    } else {
      _c.stop();
      _c.value = 0;
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
        animation: _c,
        child: widget.child,
        builder: (_, child) => DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            boxShadow: widget.active ? [BoxShadow(color: Qz.gold.withValues(alpha: 0.15 + 0.35 * _c.value), blurRadius: 8 + 16 * _c.value)] : const [],
          ),
          child: SizedBox(width: double.infinity, child: child),
        ),
      );
}

class _ChestDialog extends StatefulWidget {
  final int fifty, skip, streak;
  final bool big;
  const _ChestDialog({required this.fifty, required this.skip, required this.streak, required this.big});

  @override
  State<_ChestDialog> createState() => _ChestDialogState();
}

class _ChestDialogState extends State<_ChestDialog> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1200))..forward();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final colors = Qz.hero(cs);
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 22, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 360),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Container(
            decoration: BoxDecoration(gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors)),
            child: Stack(
              children: [
                const PatternLayer(alpha: 0.06),
                Padding(
                  padding: const EdgeInsets.fromLTRB(22, 26, 22, 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedBuilder(
                        animation: _c,
                        builder: (_, child) {
                          final t = _c.value;
                          final wiggle = t < 0.45 ? sin(t * pi * 14) * 0.18 * (1 - t / 0.45) : 0.0;
                          final scale = t < 0.45 ? 1.0 : 1 + 0.35 * sin(((t - 0.45) / 0.55) * pi);
                          return Transform.rotate(angle: wiggle, child: Transform.scale(scale: scale, child: child));
                        },
                        child: Text(widget.big ? '👑' : '🎁', style: const TextStyle(fontSize: 82)),
                      ),
                      const SizedBox(height: 8),
                      Text(widget.big ? l10n.sahabaGrandChest : l10n.sahabaChestOpened,
                          style: const TextStyle(color: Qz.gold, fontSize: 24, fontWeight: FontWeight.w900)),
                      const SizedBox(height: 14),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          _reward('✂️', '+${qNum(widget.fifty, ar)}', '50:50'),
                          const SizedBox(width: 12),
                          _reward('⏭️', '+${qNum(widget.skip, ar)}', l10n.sahabaSkipWord),
                        ],
                      ),
                      const SizedBox(height: 14),
                      Text(
                        l10n.sahabaChestStreakDays(qNum(widget.streak, ar)),
                        style: TextStyle(color: Colors.white.withValues(alpha: 0.85), fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                              backgroundColor: Qz.gold, foregroundColor: Colors.black, padding: const EdgeInsets.symmetric(vertical: 14), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16))),
                          onPressed: () => Navigator.pop(context),
                          child: Text(l10n.sahabaAwesomeBtn, style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15.5)),
                        ),
                      ),
                    ],
                  ),
                ),
                const ConfettiBurst(origin: Alignment(0, -0.45)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _reward(String emoji, String amount, String label) => Container(
        width: 118,
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
        child: Column(
          children: [
            Text(emoji, style: const TextStyle(fontSize: 28)),
            const SizedBox(height: 4),
            Text(amount, style: const TextStyle(color: Qz.gold, fontSize: 22, fontWeight: FontWeight.w900)),
            Text(label, style: TextStyle(color: Colors.white.withValues(alpha: 0.8), fontSize: 12.5)),
          ],
        ),
      );
}
