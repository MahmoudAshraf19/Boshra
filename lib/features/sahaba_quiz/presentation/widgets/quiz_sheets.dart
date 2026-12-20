import 'dart:math';

import 'package:flutter/material.dart';

import 'package:boshra/l10n/app_localizations.dart';
import 'package:boshra/features/quran/data/quran_i18n.dart';
import '../../data/sahaba_questions.dart';
import 'quiz_ui.dart';

// ====================================================================== reward dialog

/// Celebration shown after a correct answer: medal reveal, points, streak and rank-ups.
class SahabaRewardDialog extends StatefulWidget {
  final QuizGift gift;
  final int points, streak, medalNumber, medalTotal;
  final bool daily, newLevelUnlocked;
  final QuizLevel level;
  const SahabaRewardDialog({
    super.key,
    required this.gift,
    required this.points,
    required this.streak,
    required this.medalNumber,
    required this.medalTotal,
    required this.daily,
    required this.newLevelUnlocked,
    required this.level,
  });

  @override
  State<SahabaRewardDialog> createState() => _SahabaRewardDialogState();
}

class _SahabaRewardDialogState extends State<SahabaRewardDialog> with TickerProviderStateMixin {
  late final AnimationController _in = AnimationController(vsync: this, duration: const Duration(milliseconds: 1300))..forward();
  late final AnimationController _rays = AnimationController(vsync: this, duration: const Duration(seconds: 16))..repeat();

  @override
  void dispose() {
    _in.dispose();
    _rays.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final colors = Qz.hero(cs);
    final g = widget.gift;
    final ar = context.isAr;
    return Dialog(
      backgroundColor: Colors.transparent,
      elevation: 0,
      insetPadding: const EdgeInsets.symmetric(horizontal: 18, vertical: 24),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: colors),
            ),
            child: Stack(
              children: [
                const PatternLayer(alpha: 0.06),
                SingleChildScrollView(
                  padding: const EdgeInsets.fromLTRB(22, 24, 22, 20),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
                        decoration: BoxDecoration(color: Qz.good, borderRadius: BorderRadius.circular(20)),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.check_circle_rounded, color: Colors.white, size: 18),
                            const SizedBox(width: 6),
                            Text(l10n.sahabaCorrectExcl,
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 14)),
                          ],
                        ),
                      ),
                      SizedBox(
                        height: 220,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            RepaintBoundary(
                              child: RotationTransition(
                                turns: _rays,
                                child: CustomPaint(size: const Size.square(220), painter: _RaysPainter()),
                              ),
                            ),
                            AnimatedBuilder(
                              animation: _in,
                              builder: (_, child) => Transform.scale(
                                scale: Curves.elasticOut.transform(_in.value.clamp(0.0, 1.0)),
                                child: child,
                              ),
                              child: Container(
                                width: 140,
                                height: 140,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: RadialGradient(colors: [Colors.white.withValues(alpha: 0.28), Colors.white.withValues(alpha: 0.06)]),
                                  border: Border.all(color: Qz.gold, width: 3),
                                  boxShadow: [BoxShadow(color: Qz.gold.withValues(alpha: 0.45), blurRadius: 28, spreadRadius: 2)],
                                ),
                                child: Text(g.emoji, style: const TextStyle(fontSize: 72)),
                              ),
                            ),
                          ],
                        ),
                      ),
                      Text(l10n.sahabaNewMedal,
                          style: TextStyle(color: Colors.white.withValues(alpha: 0.75), fontSize: 12.5, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text(context.qt(g.titleAr, g.titleEn),
                          textAlign: TextAlign.center,
                          style: const TextStyle(color: Qz.gold, fontSize: 22, fontWeight: FontWeight.w900, height: 1.3)),
                      const SizedBox(height: 12),
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(18)),
                        child: Text('🤲 ${context.qt(g.wishAr, g.wishEn)}',
                            textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 14.5, height: 1.6)),
                      ),
                      if (widget.newLevelUnlocked) ...[
                        const SizedBox(height: 12),
                        FadeSlideIn(
                          delay: const Duration(milliseconds: 500),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                            decoration: BoxDecoration(
                              gradient: const LinearGradient(colors: [Qz.gold, Qz.goldDeep]),
                              borderRadius: BorderRadius.circular(18),
                              boxShadow: [BoxShadow(color: Qz.gold.withValues(alpha: 0.4), blurRadius: 16)],
                            ),
                            child: Row(
                              children: [
                                Text(widget.level.emoji, style: const TextStyle(fontSize: 30)),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(l10n.sahabaNewRankUnlocked,
                                          style: const TextStyle(color: Colors.black87, fontWeight: FontWeight.w900, fontSize: 13)),
                                      Text(context.qt(widget.level.ar, widget.level.en),
                                          style: const TextStyle(color: Colors.black, fontWeight: FontWeight.w900, fontSize: 16)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        alignment: WrapAlignment.center,
                        children: [
                          _chip(Row(mainAxisSize: MainAxisSize.min, children: [
                            AnimatedCount(
                                value: widget.points,
                                prefix: '+',
                                style: const TextStyle(color: Qz.gold, fontWeight: FontWeight.w900, fontSize: 15)),
                            const SizedBox(width: 4),
                            Text(l10n.sahabaPtsShort,
                                style: const TextStyle(color: Qz.gold, fontWeight: FontWeight.w800, fontSize: 13)),
                          ])),
                          if (widget.daily && widget.streak >= 2)
                            _chip(Text('🔥 ${qNum(widget.streak, ar)} ${l10n.tasbihDayStreak}',
                                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13))),
                          _chip(Text('🏅 ${qNum(widget.medalNumber, ar)}/${qNum(widget.medalTotal, ar)}',
                              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 13))),
                        ],
                      ),
                      const SizedBox(height: 18),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: Qz.gold,
                            foregroundColor: Colors.black,
                            padding: const EdgeInsets.symmetric(vertical: 14),
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                          ),
                          onPressed: () => Navigator.pop(context),
                          child: Text(l10n.sahabaThanksBtn,
                              style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 15.5)),
                        ),
                      ),
                    ],
                  ),
                ),
                const ConfettiBurst(origin: Alignment(0, -0.35)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _chip(Widget child) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.12), borderRadius: BorderRadius.circular(20)),
        child: child,
      );
}

class _RaysPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final c = size.center(Offset.zero);
    final paint = Paint()..color = Qz.gold.withValues(alpha: 0.16);
    const n = 14;
    for (var i = 0; i < n; i++) {
      final a = i * 2 * pi / n;
      final path = Path()
        ..moveTo(c.dx, c.dy)
        ..lineTo(c.dx + cos(a - 0.09) * size.width / 2, c.dy + sin(a - 0.09) * size.width / 2)
        ..lineTo(c.dx + cos(a + 0.09) * size.width / 2, c.dy + sin(a + 0.09) * size.width / 2)
        ..close();
      canvas.drawPath(path, paint);
    }
  }

  @override
  bool shouldRepaint(_RaysPainter old) => false;
}

// ====================================================================== medal sheet

void showGiftSheet(BuildContext context, {required QuizGift gift, required int number, required int total}) {
  final cs = Theme.of(context).colorScheme;
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    backgroundColor: cs.surface,
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    builder: (ctx) {
      final l10n = AppLocalizations.of(ctx)!;
      final ar = ctx.isAr;
      return SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 0, 24, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 112,
                height: 112,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: Qz.gold.withValues(alpha: 0.14),
                  border: Border.all(color: Qz.gold, width: 2.5),
                  boxShadow: [BoxShadow(color: Qz.gold.withValues(alpha: 0.3), blurRadius: 22)],
                ),
                child: Text(gift.emoji, style: const TextStyle(fontSize: 58)),
              ),
              const SizedBox(height: 14),
              Pill(text: '${l10n.sahabaMedalWord} ${qNum(number, ar)}/${qNum(total, ar)}', color: Qz.goldDeep),
              const SizedBox(height: 10),
              Text(ctx.qt(gift.titleAr, gift.titleEn),
                  textAlign: TextAlign.center, style: const TextStyle(fontSize: 21, fontWeight: FontWeight.w900, height: 1.3)),
              const SizedBox(height: 12),
              SoftCard(
                color: cs.primaryContainer.withValues(alpha: 0.28),
                child: Text('🤲 ${ctx.qt(gift.wishAr, gift.wishEn)}',
                    textAlign: TextAlign.center, style: const TextStyle(fontSize: 15.5, height: 1.65)),
              ),
            ],
          ),
        ),
      );
    },
  );
}

// ====================================================================== levels roadmap

void showLevelsSheet(BuildContext context, int points) {
  final cs = Theme.of(context).colorScheme;
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: cs.surface,
    constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.88),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    builder: (ctx) {
      final l10n = AppLocalizations.of(ctx)!;
      final ar = ctx.isAr;
      final levels = SahabaQuestions.levels;
      final current = SahabaQuestions.levelFor(points);
      return SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
          shrinkWrap: true,
          children: [
            SectionTitle(
              title: l10n.sahabaSeerahRanks,
              subtitle: l10n.sahabaSeerahRanksSub,
            ),
            const SizedBox(height: 16),
            for (var i = 0; i < levels.length; i++)
              _LevelRow(
                level: levels[i],
                next: i + 1 < levels.length ? levels[i + 1] : null,
                points: points,
                isCurrent: levels[i].minPoints == current.minPoints,
                isLast: i == levels.length - 1,
                ar: ar,
              ),
          ],
        ),
      );
    },
  );
}

class _LevelRow extends StatelessWidget {
  final QuizLevel level;
  final QuizLevel? next;
  final int points;
  final bool isCurrent, isLast, ar;
  const _LevelRow({required this.level, required this.next, required this.points, required this.isCurrent, required this.isLast, required this.ar});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final cs = Theme.of(context).colorScheme;
    final reached = points >= level.minPoints;
    final progress = (isCurrent && next != null) ? (points - level.minPoints) / (next!.minPoints - level.minPoints) : (reached ? 1.0 : 0.0);
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 56,
            child: Column(
              children: [
                Container(
                  width: 52,
                  height: 52,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: reached ? Qz.gold.withValues(alpha: 0.16) : cs.surfaceContainerHighest.withValues(alpha: 0.6),
                    border: Border.all(color: isCurrent ? Qz.gold : (reached ? Qz.gold.withValues(alpha: 0.5) : cs.outlineVariant), width: isCurrent ? 3 : 1.5),
                    boxShadow: isCurrent ? [BoxShadow(color: Qz.gold.withValues(alpha: 0.35), blurRadius: 14)] : const [],
                  ),
                  child: Opacity(opacity: reached ? 1 : 0.35, child: Text(level.emoji, style: const TextStyle(fontSize: 26))),
                ),
                if (!isLast)
                  Expanded(
                    child: Container(
                      width: 3,
                      margin: const EdgeInsets.symmetric(vertical: 3),
                      decoration: BoxDecoration(
                        color: reached && points >= (next?.minPoints ?? 1 << 30) ? Qz.gold : cs.outlineVariant.withValues(alpha: 0.6),
                        borderRadius: BorderRadius.circular(3),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(top: 4, bottom: isLast ? 0 : 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(context.qt(level.ar, level.en),
                            style: TextStyle(
                                fontSize: 16.5,
                                fontWeight: FontWeight.w800,
                                color: reached ? cs.onSurface : cs.onSurfaceVariant.withValues(alpha: 0.7))),
                      ),
                      if (isCurrent) Pill(text: l10n.sahabaYouBadge, color: Qz.goldDeep, filled: true),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    level.minPoints == 0
                        ? l10n.sahabaStartingRank
                        : '${qNum(level.minPoints, ar)} ${l10n.sahabaPointsUnit}',
                    style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5),
                  ),
                  if (isCurrent && next != null) ...[
                    const SizedBox(height: 8),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: progress.clamp(0.0, 1.0),
                        minHeight: 8,
                        color: Qz.gold,
                        backgroundColor: cs.outlineVariant.withValues(alpha: 0.5),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      l10n.sahabaPointsToGo(qNum(next!.minPoints - points, ar)),
                      style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ====================================================================== review sheet

/// Read-only look back at an already answered day. Never touches stored progress.
void showReviewSheet(BuildContext context, {required SahabaQuestion q, required bool wasCorrect, required String dayLabel}) {
  final cs = Theme.of(context).colorScheme;
  showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    isScrollControlled: true,
    backgroundColor: cs.surface,
    constraints: BoxConstraints(maxHeight: MediaQuery.sizeOf(context).height * 0.85),
    shape: const RoundedRectangleBorder(borderRadius: BorderRadius.vertical(top: Radius.circular(28))),
    builder: (ctx) {
      final l10n = AppLocalizations.of(ctx)!;
      return SafeArea(
      child: ListView(
        shrinkWrap: true,
        padding: const EdgeInsets.fromLTRB(22, 0, 22, 22),
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              Pill(text: dayLabel, emoji: '📅', color: cs.primary),
              DifficultyChip(level: q.level),
              Pill(
                text: wasCorrect ? l10n.sahabaGotItBadge : l10n.sahabaMissedBadge,
                emoji: wasCorrect ? '✅' : '🌿',
                color: wasCorrect ? Qz.good : Qz.warn,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(ctx.qt(q.qAr, q.qEn), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.w800, height: 1.55)),
          const SizedBox(height: 16),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Qz.good.withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Qz.good.withValues(alpha: 0.6), width: 1.5),
            ),
            child: Row(
              children: [
                const Icon(Icons.check_circle_rounded, color: Qz.good),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(ctx.qt(q.ar[q.answer], q.en[q.answer]),
                      style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.w800, height: 1.4)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          SoftCard(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('📖', style: TextStyle(fontSize: 20)),
                const SizedBox(width: 10),
                Expanded(child: Text(ctx.qt(q.expAr, q.expEn), style: const TextStyle(height: 1.65, fontSize: 14.5))),
              ],
            ),
          ),
        ],
      ),
    );
    },
  );
}
