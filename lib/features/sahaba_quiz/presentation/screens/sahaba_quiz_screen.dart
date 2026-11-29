import 'dart:math';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'package:boshra/features/quran/data/quran_i18n.dart';
import '../../data/sahaba_questions.dart';
import '../../data/sahaba_quiz_store.dart';

/// "Guess the Companion": one question per day (365 in a year, easy / medium / hard).
/// Today's question and any missed day can be answered; upcoming days stay locked.
class SahabaQuizScreen extends StatefulWidget {
  const SahabaQuizScreen({super.key});

  @override
  State<SahabaQuizScreen> createState() => _SahabaQuizScreenState();
}

class _SahabaQuizScreenState extends State<SahabaQuizScreen> {
  final ScrollController _scroll = ScrollController();
  QuizProgress? _p;
  SahabaQuestion? _q;
  List<int> _order = const [0, 1, 2, 3];
  int? _picked; // index in the displayed order
  int _day = 0; // the day number of the question on screen
  int _shownMissed = 7;

  bool get _isToday => _p != null && _day == _p!.today;

  @override
  void initState() {
    super.initState();
    _init();
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  Future<void> _init() async {
    final p = await SahabaQuizStore.load();
    if (!mounted) return;
    setState(() => _p = p);
    if (!p.dailyDone) _show(p.today);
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
    });
    if (_scroll.hasClients) {
      _scroll.animateTo(0, duration: const Duration(milliseconds: 300), curve: Curves.easeOut);
    }
  }

  void _openNextMissed() {
    final p = _p;
    if (p == null || p.missedDays.isEmpty) return;
    _show(p.missedDays.first);
  }

  Future<void> _pick(int displayIndex) async {
    final q = _q;
    if (q == null || _picked != null) return;
    final correct = _order[displayIndex] == q.answer;
    final wasToday = _isToday;
    setState(() => _picked = displayIndex);
    final res = await SahabaQuizStore.record(day: _day, level: q.level, correct: correct);
    final p = await SahabaQuizStore.load();
    if (!mounted) return;
    setState(() => _p = p);
    if (res == null) return;
    if (correct) {
      HapticFeedback.mediumImpact();
      await Future.delayed(const Duration(milliseconds: 450));
      if (!mounted) return;
      final gift = SahabaQuestions.gifts[(res.totalCorrect - 1) % SahabaQuestions.gifts.length];
      await showDialog<void>(
        context: context,
        barrierDismissible: true,
        builder: (_) => _RewardDialog(
          gift: gift,
          points: res.pointsGained,
          streak: res.streak,
          daily: wasToday,
          newLevelUnlocked: res.newLevelUnlocked,
        ),
      );
    } else {
      HapticFeedback.lightImpact();
    }
  }

  String _dayLabel(BuildContext context, int day, int today) {
    final diff = today - day;
    final d = DateTime(2024, 1, 1 + day);
    final date = '${d.day}/${d.month}';
    if (diff == 1) return context.qt('أمس • $date', 'Yesterday • $date');
    if (diff == 2) return context.qt('أول أمس • $date', '2 days ago • $date');
    final unit = diff <= 10 ? 'أيام' : 'يومًا';
    return context.qt('قبل ${qNum(diff, true)} $unit • $date', '$diff days ago • $date');
  }

  Widget _levelChip(BuildContext context, int level) {
    final color = level == 1 ? Colors.green : (level == 2 ? Colors.orange : Colors.redAccent);
    final label = level == 1
        ? context.qt('سهل', 'Easy')
        : (level == 2 ? context.qt('متوسط', 'Medium') : context.qt('صعب', 'Hard'));
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.15), borderRadius: BorderRadius.circular(10)),
      child: Text(label, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.w700)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final p = _p;
    return Scaffold(
      appBar: AppBar(title: Text(context.qt('اعرف الصحابي', 'Guess the Companion'))),
      body: p == null
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              controller: _scroll,
              padding: const EdgeInsets.fromLTRB(18, 8, 18, 32),
              children: [
                _header(context, cs, p),
                const SizedBox(height: 16),
                if (_q != null) _questionCard(context, cs, p) else _doneCard(context, cs, p),
                const SizedBox(height: 18),
                _missedSection(context, cs, p),
                const SizedBox(height: 22),
                _giftsSection(context, cs, p),
              ],
            ),
    );
  }

  Widget _header(BuildContext context, ColorScheme cs, QuizProgress p) {
    final ar = context.isAr;
    final lvl = SahabaQuestions.levelFor(p.points);
    final next = SahabaQuestions.nextLevel(p.points);
    final progress = next == null ? 1.0 : (p.points - lvl.minPoints) / (next.minPoints - lvl.minPoints);
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [cs.primary, cs.primary.withValues(alpha: 0.7)]),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Text(lvl.emoji, style: const TextStyle(fontSize: 40)),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(context.qt(lvl.ar, lvl.en),
                        style: TextStyle(color: cs.onPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
                    Text(context.qt('${qNum(p.points, ar)} نقطة', '${p.points} points'),
                        style: TextStyle(color: cs.onPrimary.withValues(alpha: 0.85))),
                  ],
                ),
              ),
              if (p.streak > 0)
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Text('🔥 ${qNum(p.streak, ar)}',
                      style: TextStyle(color: cs.onPrimary, fontWeight: FontWeight.bold)),
                ),
            ],
          ),
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: LinearProgressIndicator(
              value: progress.clamp(0.0, 1.0),
              minHeight: 8,
              backgroundColor: Colors.white.withValues(alpha: 0.2),
              valueColor: AlwaysStoppedAnimation(cs.onPrimary),
            ),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              if (next != null)
                Expanded(
                  child: Text(
                    context.qt('التالي: ${next.ar} ${next.emoji}', 'Next: ${next.en} ${next.emoji}'),
                    style: TextStyle(color: cs.onPrimary.withValues(alpha: 0.85), fontSize: 12),
                  ),
                )
              else
                const Spacer(),
              Text(
                context.qt('أجبت ${qNum(p.answered.length, ar)} سؤال', '${p.answered.length} answered'),
                style: TextStyle(color: cs.onPrimary.withValues(alpha: 0.85), fontSize: 12),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _questionCard(BuildContext context, ColorScheme cs, QuizProgress p) {
    final q = _q!;
    final answered = _picked != null;
    final wasCorrect = answered && _order[_picked!] == q.answer;
    final today = _isToday;
    final remaining = p.missedDays.length;
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: cs.primary.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  today
                      ? context.qt('🎯 تحدّي اليوم', '🎯 Daily challenge')
                      : context.qt('📅 ${_dayLabel(context, _day, p.today)}', '📅 ${_dayLabel(context, _day, p.today)}'),
                  style: TextStyle(color: cs.primary, fontWeight: FontWeight.w600, fontSize: 12),
                ),
              ),
              const SizedBox(width: 8),
              _levelChip(context, q.level),
            ],
          ),
          const SizedBox(height: 12),
          Text(context.qt(q.qAr, q.qEn), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold, height: 1.5)),
          const SizedBox(height: 14),
          for (var i = 0; i < 4; i++) _optionTile(context, cs, q, i),
          if (answered) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: (wasCorrect ? Colors.green : Colors.orange).withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Text(
                (wasCorrect
                        ? context.qt('أحسنت! ', 'Well done! ')
                        : context.qt('الإجابة: ${q.ar[q.answer]}. ', 'Answer: ${q.en[q.answer]}. ')) +
                    context.qt(q.expAr, q.expEn),
                style: const TextStyle(height: 1.6),
              ),
            ),
            if (!wasCorrect)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(context.qt('محاولة جميلة! كل يوم فرصة جديدة 🌿', 'Nice try! Every day is a new chance 🌿'),
                    style: TextStyle(color: cs.onSurfaceVariant)),
              ),
            const SizedBox(height: 12),
            if (remaining > 0)
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _openNextMissed,
                  icon: const Icon(Icons.history_rounded),
                  label: Text(context.qt('سؤال فاتك (${qNum(remaining, context.isAr)} متبقي)', 'A missed question ($remaining left)')),
                ),
              )
            else
              Text(context.qt('خلّصت كل الأسئلة المتاحة 🎉 سؤال جديد بكرة بإذن الله', 'You have finished everything available 🎉 A new one tomorrow, insha’Allah'),
                  style: TextStyle(color: cs.onSurfaceVariant)),
          ],
        ],
      ),
    );
  }

  Widget _optionTile(BuildContext context, ColorScheme cs, SahabaQuestion q, int i) {
    final real = _order[i];
    final answered = _picked != null;
    final isCorrect = real == q.answer;
    final isPicked = _picked == i;
    Color border = cs.outlineVariant;
    Color bg = cs.surface;
    IconData? icon;
    if (answered) {
      if (isCorrect) {
        border = Colors.green;
        bg = Colors.green.withValues(alpha: 0.14);
        icon = Icons.check_circle_rounded;
      } else if (isPicked) {
        border = Colors.redAccent;
        bg = Colors.redAccent.withValues(alpha: 0.12);
        icon = Icons.cancel_rounded;
      }
    }
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: answered ? null : () => _pick(i),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
          decoration: BoxDecoration(
            color: bg,
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: border, width: answered && (isCorrect || isPicked) ? 2 : 1),
          ),
          child: Row(
            children: [
              Expanded(child: Text(context.qt(q.ar[real], q.en[real]), style: const TextStyle(fontSize: 16))),
              if (icon != null) Icon(icon, color: isCorrect ? Colors.green : Colors.redAccent),
            ],
          ),
        ),
      ),
    );
  }

  Widget _doneCard(BuildContext context, ColorScheme cs, QuizProgress p) {
    final ar = context.isAr;
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: cs.surfaceContainerHighest.withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        children: [
          Text(p.dailyCorrect ? '✅' : '🌿', style: const TextStyle(fontSize: 44)),
          const SizedBox(height: 8),
          Text(
            p.dailyCorrect
                ? context.qt('خلّصت تحدّي اليوم بنجاح!', 'You aced today’s challenge!')
                : context.qt('خلّصت محاولة اليوم', 'Today’s attempt is done'),
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 6),
          Text(context.qt('🔒 سؤال بكرة يتفتح بعد منتصف الليل', '🔒 Tomorrow’s question unlocks after midnight'),
              style: TextStyle(color: cs.onSurfaceVariant)),
          if (p.missed > 0) ...[
            const SizedBox(height: 14),
            FilledButton.icon(
              onPressed: _openNextMissed,
              icon: const Icon(Icons.history_rounded),
              label: Text(context.qt('جاوب على سؤال فاتك (${qNum(p.missed, ar)})', 'Answer a missed question (${p.missed})')),
            ),
          ],
        ],
      ),
    );
  }

  Widget _missedSection(BuildContext context, ColorScheme cs, QuizProgress p) {
    final days = p.missedDays;
    if (days.isEmpty) return const SizedBox.shrink();
    final ar = context.isAr;
    final shown = days.take(_shownMissed).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.qt('📅 أسئلة فاتتك (${qNum(days.length, ar)})', '📅 Missed questions (${days.length})'),
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 4),
        Text(context.qt('تقدر تجاوبها في أي وقت، بنص النقاط', 'Answer them any time, for half the points'),
            style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12)),
        const SizedBox(height: 10),
        for (final d in shown)
          Padding(
            padding: const EdgeInsets.only(bottom: 8),
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => _show(d),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
                decoration: BoxDecoration(
                  color: _q != null && _day == d ? cs.primary.withValues(alpha: 0.12) : cs.surfaceContainerHighest.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Text('❓', style: TextStyle(fontSize: 22)),
                    const SizedBox(width: 10),
                    Expanded(child: Text(_dayLabel(context, d, p.today), style: const TextStyle(fontWeight: FontWeight.w600))),
                    _levelChip(context, SahabaQuestions.forDay(d).level),
                    const SizedBox(width: 6),
                    Icon(Icons.chevron_right_rounded, color: cs.onSurfaceVariant),
                  ],
                ),
              ),
            ),
          ),
        if (days.length > _shownMissed)
          Center(
            child: TextButton(
              onPressed: () => setState(() => _shownMissed += 10),
              child: Text(context.qt('عرض المزيد', 'Show more')),
            ),
          ),
      ],
    );
  }

  Widget _giftsSection(BuildContext context, ColorScheme cs, QuizProgress p) {
    final gifts = SahabaQuestions.gifts;
    final unlocked = min(p.correct, gifts.length);
    final ar = context.isAr;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(context.qt('🏅 الأوسمة والجوائز (${qNum(unlocked, ar)}/${qNum(gifts.length, ar)})', '🏅 Medals & Gifts ($unlocked/${gifts.length})'),
            style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        Wrap(
          spacing: 10,
          runSpacing: 10,
          children: [
            for (var i = 0; i < gifts.length; i++)
              InkWell(
                borderRadius: BorderRadius.circular(16),
                onTap: i < unlocked ? () => _showGift(context, gifts[i]) : null,
                child: Container(
                  width: 72,
                  height: 72,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: i < unlocked ? cs.primary.withValues(alpha: 0.12) : cs.surfaceContainerHighest.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(16),
                    border: i < unlocked ? Border.all(color: cs.primary.withValues(alpha: 0.35), width: 1.5) : null,
                  ),
                  child: Text(i < unlocked ? gifts[i].emoji : '🔒',
                      style: TextStyle(fontSize: 30, color: i < unlocked ? null : Colors.grey)),
                ),
              ),
          ],
        ),
      ],
    );
  }

  void _showGift(BuildContext context, QuizGift g) {
    showDialog<void>(
      context: context,
      builder: (_) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        title: Row(
          children: [
            Text(g.emoji, style: const TextStyle(fontSize: 32)),
            const SizedBox(width: 10),
            Expanded(child: Text(context.qt(g.titleAr, g.titleEn), style: const TextStyle(fontWeight: FontWeight.bold))),
          ],
        ),
        content: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.primaryContainer.withValues(alpha: 0.25),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Text('🤲 ${context.qt(g.wishAr, g.wishEn)}', style: const TextStyle(fontSize: 16, height: 1.6)),
        ),
        actions: [TextButton(onPressed: () => Navigator.pop(context), child: Text(context.qt('تمام', 'OK')))],
      ),
    );
  }
}

class _RewardDialog extends StatefulWidget {
  final QuizGift gift;
  final int points, streak;
  final bool daily;
  final bool newLevelUnlocked;
  const _RewardDialog({
    required this.gift,
    required this.points,
    required this.streak,
    required this.daily,
    this.newLevelUnlocked = false,
  });

  @override
  State<_RewardDialog> createState() => _RewardDialogState();
}

class _RewardDialogState extends State<_RewardDialog> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1600))..forward();
  late final List<_Spark> _sparks = List.generate(16, (i) {
    final r = Random(i * 7 + 3);
    return _Spark(angle: r.nextDouble() * 2 * pi, dist: 70 + r.nextDouble() * 80, size: 12 + r.nextDouble() * 12);
  });

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final g = widget.gift;
    final ar = context.isAr;
    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(context.qt('إجابة صحيحة! 🎉', 'Correct! 🎉'), style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(context.qt('حصلت على وسام تكريمي 🏅', 'You earned an honor medal 🏅'),
                style: TextStyle(fontSize: 13.5, color: cs.primary, fontWeight: FontWeight.w600)),
            SizedBox(
              height: 175,
              child: AnimatedBuilder(
                animation: _c,
                builder: (_, __) {
                  final t = Curves.easeOut.transform(_c.value);
                  return Stack(
                    alignment: Alignment.center,
                    children: [
                      for (final s in _sparks)
                        Transform.translate(
                          offset: Offset(cos(s.angle) * s.dist * t, sin(s.angle) * s.dist * t),
                          child: Opacity(opacity: (1 - _c.value).clamp(0.0, 1.0), child: Text('✨', style: TextStyle(fontSize: s.size))),
                        ),
                      Transform.scale(
                        scale: Curves.elasticOut.transform(_c.value.clamp(0.0, 1.0)),
                        child: Container(
                          padding: const EdgeInsets.all(18),
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: cs.primary.withValues(alpha: 0.12),
                            border: Border.all(color: Colors.amber.shade600, width: 2.5),
                            boxShadow: [
                              BoxShadow(color: Colors.amber.withValues(alpha: 0.25), blurRadius: 18, spreadRadius: 3),
                            ],
                          ),
                          child: Text(g.emoji, style: const TextStyle(fontSize: 72)),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
            Text(context.qt(g.titleAr, g.titleEn), style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold, color: cs.primary)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest.withValues(alpha: 0.5),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text('🤲 ${context.qt(g.wishAr, g.wishEn)}', textAlign: TextAlign.center, style: const TextStyle(fontSize: 14.5, height: 1.5)),
            ),
            const SizedBox(height: 12),
            if (widget.newLevelUnlocked)
              Container(
                margin: const EdgeInsets.only(bottom: 10),
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.amber.shade100,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.amber.shade700, width: 1.2),
                ),
                child: Text(
                  context.qt('👑 مبارك! ارتقيت لرتبة جديدة في السيرة', '👑 Congratulations! New rank unlocked'),
                  style: TextStyle(color: Colors.amber.shade900, fontWeight: FontWeight.bold, fontSize: 13),
                ),
              ),
            Wrap(
              spacing: 8,
              children: [
                Chip(
                  backgroundColor: cs.primaryContainer.withValues(alpha: 0.4),
                  label: Text('+${qNum(widget.points, ar)} ${context.qt('نقطة', 'pts')}', style: const TextStyle(fontWeight: FontWeight.bold)),
                ),
                if (widget.daily && widget.streak >= 2)
                  Chip(
                    backgroundColor: Colors.orange.withValues(alpha: 0.2),
                    label: Text('🔥 ${qNum(widget.streak, ar)} ${context.qt('أيام متتالية', 'streak')}', style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
              ],
            ),
            const SizedBox(height: 10),
            FilledButton.icon(
              onPressed: () => Navigator.pop(context),
              icon: const Icon(Icons.check_circle_outline),
              label: Text(context.qt('مبارك، شكرًا!', 'Thank you!')),
            ),
          ],
        ),
      ),
    );
  }
}

class _Spark {
  final double angle, dist, size;
  const _Spark({required this.angle, required this.dist, required this.size});
}
