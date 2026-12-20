import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';

import 'package:boshra/l10n/app_localizations.dart';
import 'package:boshra/features/quran/data/quran_i18n.dart';

/// Visual identity of the Sahaba quiz: deep theme-tinted emerald surfaces + warm gold rewards.
class Qz {
  Qz._();

  static const gold = Color(0xFFF2C14E);
  static const goldDeep = Color(0xFFC98A12);
  static const good = Color(0xFF2FA374);
  static const bad = Color(0xFFE35D5B);
  static const warn = Color(0xFFF29A2E);
  static const sky = Color(0xFF5AB2FF);

  /// Dark, theme-hued gradient that always keeps white text readable (light and dark themes).
  static List<Color> hero(ColorScheme cs) {
    final h = HSLColor.fromColor(cs.primary);
    final hue = h.saturation < 0.1 ? 160.0 : h.hue;
    final s = h.saturation.clamp(0.35, 0.75).toDouble();
    return [
      HSLColor.fromAHSL(1, hue, s, 0.30).toColor(),
      HSLColor.fromAHSL(1, (hue + 14) % 360, s, 0.13).toColor(),
    ];
  }

  static Color level(int l) => l == 1 ? good : (l == 2 ? warn : bad);

  static String levelLabel(BuildContext c, int l) {
    final l10n = AppLocalizations.of(c)!;
    return l == 1 ? l10n.sahabaDiffEasy : (l == 2 ? l10n.sahabaDiffMedium : l10n.sahabaDiffHard);
  }

  static String two(int n, bool ar) => n < 10 ? '${qNum(0, ar)}${qNum(n, ar)}' : qNum(n, ar);

  static String letter(BuildContext c, int i) {
    const ar = ['أ', 'ب', 'ج', 'د'];
    const en = ['A', 'B', 'C', 'D'];
    return c.isAr ? ar[i] : en[i];
  }
}

// ---------------------------------------------------------------- decoration

/// Subtle eight-pointed-star lattice used behind hero surfaces.
class PatternPainter extends CustomPainter {
  final Color color;
  final double cell;
  const PatternPainter({required this.color, this.cell = 54});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1;
    final r = cell * 0.36;
    var row = 0;
    for (double y = 0; y < size.height + cell; y += cell * 0.9) {
      final shift = row.isOdd ? cell / 2 : 0.0;
      for (double x = -cell; x < size.width + cell; x += cell) {
        final c = Offset(x + shift, y);
        final path = Path();
        for (var i = 0; i < 16; i++) {
          final rad = i.isEven ? r : r * 0.765;
          final a = i * pi / 8 - pi / 2;
          final pt = Offset(c.dx + cos(a) * rad, c.dy + sin(a) * rad);
          i == 0 ? path.moveTo(pt.dx, pt.dy) : path.lineTo(pt.dx, pt.dy);
        }
        path.close();
        canvas.drawPath(path, paint);
      }
      row++;
    }
  }

  @override
  bool shouldRepaint(PatternPainter old) => old.color != color || old.cell != cell;
}

class PatternLayer extends StatelessWidget {
  final double alpha;
  const PatternLayer({super.key, this.alpha = 0.07});

  @override
  Widget build(BuildContext context) => Positioned.fill(
        child: IgnorePointer(
          child: RepaintBoundary(
            child: CustomPaint(painter: PatternPainter(color: Colors.white.withValues(alpha: alpha))),
          ),
        ),
      );
}

class SoftCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final Color? borderColor;
  final Gradient? gradient;
  final double radius;
  const SoftCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color,
    this.borderColor,
    this.gradient,
    this.radius = 22,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: gradient == null ? (color ?? cs.surfaceContainerHighest.withValues(alpha: 0.4)) : null,
        gradient: gradient,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: borderColor ?? cs.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: child,
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget? trailing;
  const SectionTitle({super.key, required this.title, this.subtitle, this.trailing});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, height: 1.3)),
              if (subtitle != null)
                Padding(
                  padding: const EdgeInsets.only(top: 3),
                  child: Text(subtitle!, style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5, height: 1.4)),
                ),
            ],
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

// ---------------------------------------------------------------- micro-interactions

/// Tactile press feedback (scale) for any tappable surface.
class Pressable extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double scale;
  const Pressable({super.key, required this.child, this.onTap, this.scale = 0.97});

  @override
  State<Pressable> createState() => _PressableState();
}

class _PressableState extends State<Pressable> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null;
    return Semantics(
      button: enabled,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: enabled ? (_) => setState(() => _down = true) : null,
        onTapUp: enabled ? (_) => setState(() => _down = false) : null,
        onTapCancel: enabled ? () => setState(() => _down = false) : null,
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _down ? widget.scale : 1,
          duration: const Duration(milliseconds: 90),
          curve: Curves.easeOut,
          child: widget.child,
        ),
      ),
    );
  }
}

class FadeSlideIn extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final Duration duration;
  final double dy;
  const FadeSlideIn({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 420),
    this.dy = 0.08,
  });

  @override
  State<FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<FadeSlideIn> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.duration);
  late final Animation<double> _a = CurvedAnimation(parent: _c, curve: Curves.easeOutCubic);
  Timer? _t;

  @override
  void initState() {
    super.initState();
    if (widget.delay == Duration.zero) {
      _c.forward();
    } else {
      _t = Timer(widget.delay, () {
        if (mounted) _c.forward();
      });
    }
  }

  @override
  void dispose() {
    _t?.cancel();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => FadeTransition(
        opacity: _a,
        child: SlideTransition(
          position: Tween<Offset>(begin: Offset(0, widget.dy), end: Offset.zero).animate(_a),
          child: widget.child,
        ),
      );
}

/// Smoothly counts a number up/down whenever [value] changes.
class AnimatedCount extends StatelessWidget {
  final int value;
  final TextStyle? style;
  final String prefix, suffix;
  const AnimatedCount({super.key, required this.value, this.style, this.prefix = '', this.suffix = ''});

  @override
  Widget build(BuildContext context) {
    final ar = context.isAr;
    return TweenAnimationBuilder<int>(
      tween: IntTween(begin: 0, end: value),
      duration: const Duration(milliseconds: 900),
      curve: Curves.easeOutCubic,
      builder: (_, v, __) => Text('$prefix${qNum(v, ar)}$suffix', style: style),
    );
  }
}

/// Collapses (height + fade) instead of popping out, e.g. the options removed by 50:50.
class Collapsible extends StatelessWidget {
  final bool hidden;
  final Widget child;
  const Collapsible({super.key, required this.hidden, required this.child});

  @override
  Widget build(BuildContext context) => IgnorePointer(
        ignoring: hidden,
        child: ClipRect(
          child: AnimatedAlign(
            duration: const Duration(milliseconds: 320),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            heightFactor: hidden ? 0.0 : 1.0,
            child: AnimatedOpacity(
              duration: const Duration(milliseconds: 220),
              opacity: hidden ? 0 : 1,
              child: child,
            ),
          ),
        ),
      );
}

// ---------------------------------------------------------------- rings & bars

class RingPainter extends CustomPainter {
  final double progress;
  final Color track, color;
  final double stroke;
  const RingPainter(this.progress, this.track, this.color, this.stroke);

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..color = track;
    canvas.drawArc(rect, 0, 2 * pi, false, base);
    if (progress <= 0) return;
    final arc = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round
      ..color = color;
    canvas.drawArc(rect, -pi / 2, 2 * pi * progress.clamp(0.0, 1.0), false, arc);
  }

  @override
  bool shouldRepaint(RingPainter o) => o.progress != progress || o.color != color || o.track != track || o.stroke != stroke;
}

/// Level emblem wrapped by an animated XP ring.
class LevelRing extends StatelessWidget {
  final double progress;
  final String emoji;
  final double size;
  const LevelRing({super.key, required this.progress, required this.emoji, this.size = 84});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: Stack(
        alignment: Alignment.center,
        children: [
          TweenAnimationBuilder<double>(
            tween: Tween<double>(begin: 0, end: progress.clamp(0.0, 1.0).toDouble()),
            duration: const Duration(milliseconds: 1100),
            curve: Curves.easeOutCubic,
            builder: (_, v, __) => CustomPaint(
              size: Size.square(size),
              painter: RingPainter(v, Colors.white.withValues(alpha: 0.18), Qz.gold, size * 0.075),
            ),
          ),
          Container(
            width: size * 0.7,
            height: size * 0.7,
            decoration: BoxDecoration(shape: BoxShape.circle, color: Colors.white.withValues(alpha: 0.12)),
            alignment: Alignment.center,
            child: Text(emoji, style: TextStyle(fontSize: size * 0.36)),
          ),
        ],
      ),
    );
  }
}

class SegmentBar extends StatelessWidget {
  /// 0 upcoming, 1 correct, 2 wrong, 3 current
  final List<int> states;
  const SegmentBar({super.key, required this.states});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Color colorOf(int s) {
      switch (s) {
        case 1:
          return Qz.good;
        case 2:
          return Qz.bad;
        case 3:
          return Qz.gold;
        default:
          return cs.outlineVariant.withValues(alpha: 0.6);
      }
    }

    return Row(
      children: [
        for (final s in states)
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOut,
                height: s == 3 ? 9 : 6,
                decoration: BoxDecoration(color: colorOf(s), borderRadius: BorderRadius.circular(6)),
              ),
            ),
          ),
      ],
    );
  }
}

class LivesRow extends StatefulWidget {
  final int lives, max;
  const LivesRow({super.key, required this.lives, this.max = 3});

  @override
  State<LivesRow> createState() => _LivesRowState();
}

class _LivesRowState extends State<LivesRow> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 700));

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(LivesRow old) {
    super.didUpdateWidget(old);
    _sync();
  }

  void _sync() {
    if (widget.lives == 1) {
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
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: _c,
      builder: (_, __) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < widget.max; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 2),
              child: Transform.scale(
                scale: (widget.lives == 1 && i == 0) ? 1 + 0.16 * _c.value : 1,
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 380),
                  transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
                  child: Icon(
                    i < widget.lives ? Icons.favorite_rounded : Icons.favorite_border_rounded,
                    key: ValueKey(i < widget.lives),
                    size: 26,
                    color: i < widget.lives ? Qz.bad : cs.onSurfaceVariant.withValues(alpha: 0.4),
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}

/// Circular countdown. Repaints only itself, driven by [repaint].
class TimerRing extends StatelessWidget {
  final Listenable repaint;
  final double Function() fraction;
  final int Function() seconds;
  final double size;
  const TimerRing({super.key, required this.repaint, required this.fraction, required this.seconds, this.size = 54});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: repaint,
        builder: (_, __) {
          final f = fraction().clamp(0.0, 1.0).toDouble();
          final color = f > 0.5 ? Qz.good : (f > 0.25 ? Qz.warn : Qz.bad);
          final urgent = f > 0 && f <= 0.25;
          final pulse = urgent ? 1 + 0.09 * sin(2 * pi * ((DateTime.now().millisecondsSinceEpoch % 1000) / 1000)) : 1.0;
          return SizedBox(
            width: size,
            height: size,
            child: Stack(
              alignment: Alignment.center,
              children: [
                CustomPaint(
                  size: Size.square(size),
                  painter: RingPainter(f, cs.outlineVariant.withValues(alpha: 0.5), color, 5),
                ),
                Transform.scale(
                  scale: pulse,
                  child: Text(
                    qNum(seconds(), ar),
                    style: TextStyle(fontSize: size * 0.34, fontWeight: FontWeight.w800, color: color),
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

// ---------------------------------------------------------------- chips & tiles

class DifficultyChip extends StatelessWidget {
  final int level;
  const DifficultyChip({super.key, required this.level});

  @override
  Widget build(BuildContext context) {
    final color = Qz.level(level);
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(9, 4, 11, 4),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(20)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < 3; i++)
            Container(
              width: 6,
              height: 6,
              margin: const EdgeInsetsDirectional.only(end: 3),
              decoration: BoxDecoration(shape: BoxShape.circle, color: i < level ? color : color.withValues(alpha: 0.25)),
            ),
          const SizedBox(width: 3),
          Text(Qz.levelLabel(context, level), style: TextStyle(color: color, fontSize: 11.5, fontWeight: FontWeight.w800)),
        ],
      ),
    );
  }
}

class Pill extends StatelessWidget {
  final String text;
  final String? emoji;
  final Color color;
  final bool filled;
  const Pill({super.key, required this.text, this.emoji, required this.color, this.filled = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: filled ? color : color.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (emoji != null) Text(emoji!, style: const TextStyle(fontSize: 13)),
          if (emoji != null) const SizedBox(width: 4),
          Flexible(
            child: Text(
              text,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(color: filled ? Colors.white : color, fontSize: 12.5, fontWeight: FontWeight.w800),
            ),
          ),
        ],
      ),
    );
  }
}

/// Scale-in badge that re-pops whenever [text] changes (combo counters etc.).
class PopBadge extends StatelessWidget {
  final String text;
  final Color color;
  const PopBadge({super.key, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 360),
      transitionBuilder: (c, a) => ScaleTransition(scale: CurvedAnimation(parent: a, curve: Curves.elasticOut), child: c),
      child: Container(
        key: ValueKey(text),
        padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 5),
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [color, color.withValues(alpha: 0.75)]),
          borderRadius: BorderRadius.circular(20),
          boxShadow: [BoxShadow(color: color.withValues(alpha: 0.4), blurRadius: 10)],
        ),
        child: Text(text, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w900, fontSize: 13)),
      ),
    );
  }
}

class HeroStat extends StatelessWidget {
  final String emoji, value, label;
  const HeroStat({super.key, required this.emoji, required this.value, required this.label});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        decoration: BoxDecoration(color: Colors.white.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(16)),
        child: Column(
          children: [
            Text('$emoji $value', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w800, fontSize: 15)),
            const SizedBox(height: 2),
            Text(label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.white.withValues(alpha: 0.72), fontSize: 11.5)),
          ],
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- answer option

enum OptionState { idle, correct, wrong, dimmed }

class QuizOption extends StatefulWidget {
  final String letter, text;
  final OptionState state;
  final VoidCallback? onTap;
  const QuizOption({super.key, required this.letter, required this.text, required this.state, this.onTap});

  @override
  State<QuizOption> createState() => _QuizOptionState();
}

class _QuizOptionState extends State<QuizOption> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 540));

  @override
  void didUpdateWidget(QuizOption old) {
    super.didUpdateWidget(old);
    if (old.state != widget.state && (widget.state == OptionState.wrong || widget.state == OptionState.correct)) {
      _c.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    Color bg = cs.surface, border = cs.outlineVariant, badgeBg = cs.primary.withValues(alpha: 0.10), badgeFg = cs.primary;
    double textAlpha = 1;
    IconData? icon;
    switch (widget.state) {
      case OptionState.correct:
        bg = Qz.good.withValues(alpha: 0.14);
        border = Qz.good;
        badgeBg = Qz.good;
        badgeFg = Colors.white;
        icon = Icons.check_rounded;
        break;
      case OptionState.wrong:
        bg = Qz.bad.withValues(alpha: 0.12);
        border = Qz.bad;
        badgeBg = Qz.bad;
        badgeFg = Colors.white;
        icon = Icons.close_rounded;
        break;
      case OptionState.dimmed:
        bg = cs.surface.withValues(alpha: 0.55);
        border = cs.outlineVariant.withValues(alpha: 0.4);
        textAlpha = 0.5;
        break;
      case OptionState.idle:
        break;
    }
    final emphasised = widget.state == OptionState.correct || widget.state == OptionState.wrong;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: AnimatedBuilder(
        animation: _c,
        builder: (_, child) {
          final t = _c.value;
          final dx = widget.state == OptionState.wrong ? sin(t * pi * 5) * 9 * (1 - t) : 0.0;
          final sc = widget.state == OptionState.correct ? 1 + 0.035 * sin(t * pi) : 1.0;
          return Transform.translate(offset: Offset(dx, 0), child: Transform.scale(scale: sc, child: child));
        },
        child: Pressable(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOut,
            padding: const EdgeInsetsDirectional.fromSTEB(10, 10, 14, 10),
            decoration: BoxDecoration(
              color: bg,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: border, width: emphasised ? 2 : 1.2),
              boxShadow: emphasised
                  ? [BoxShadow(color: border.withValues(alpha: 0.25), blurRadius: 14, offset: const Offset(0, 4))]
                  : const [],
            ),
            child: Row(
              children: [
                AnimatedContainer(
                  duration: const Duration(milliseconds: 240),
                  width: 36,
                  height: 36,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(color: badgeBg, borderRadius: BorderRadius.circular(12)),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 220),
                    transitionBuilder: (c, a) => ScaleTransition(scale: a, child: c),
                    child: icon != null
                        ? Icon(icon, key: ValueKey(icon), color: badgeFg, size: 22)
                        : Text(widget.letter,
                            key: const ValueKey('l'), style: TextStyle(color: badgeFg, fontWeight: FontWeight.w800, fontSize: 15)),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.text,
                    style: TextStyle(
                      fontSize: 16.5,
                      height: 1.4,
                      fontWeight: emphasised ? FontWeight.w800 : FontWeight.w600,
                      color: cs.onSurface.withValues(alpha: textAlpha),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------- confetti

class _Particle {
  final double angle, speed, size, rot, spin;
  final Color color;
  final bool circle;
  const _Particle(this.angle, this.speed, this.size, this.rot, this.spin, this.color, this.circle);
}

class ConfettiBurst extends StatefulWidget {
  final Duration duration;
  final int count;
  final Alignment origin;
  const ConfettiBurst({
    super.key,
    this.duration = const Duration(milliseconds: 2400),
    this.count = 48,
    this.origin = const Alignment(0, -0.25),
  });

  @override
  State<ConfettiBurst> createState() => _ConfettiBurstState();
}

class _ConfettiBurstState extends State<ConfettiBurst> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.duration)..forward();
  late final List<_Particle> _ps = () {
    const colors = [Qz.gold, Qz.good, Colors.white, Qz.warn, Qz.sky, Color(0xFFE77FB0)];
    final r = Random(11);
    return List.generate(widget.count, (i) {
      return _Particle(
        -pi / 2 + (r.nextDouble() - 0.5) * pi * 1.25,
        260 + r.nextDouble() * 420,
        5 + r.nextDouble() * 6,
        r.nextDouble() * pi,
        (r.nextDouble() - 0.5) * 14,
        colors[r.nextInt(colors.length)],
        r.nextInt(4) == 0,
      );
    });
  }();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Positioned.fill(
        child: IgnorePointer(
          child: RepaintBoundary(
            child: CustomPaint(painter: _ConfettiPainter(_c, _ps, widget.origin, widget.duration)),
          ),
        ),
      );
}

class _ConfettiPainter extends CustomPainter {
  final AnimationController c;
  final List<_Particle> ps;
  final Alignment origin;
  final Duration duration;
  _ConfettiPainter(this.c, this.ps, this.origin, this.duration) : super(repaint: c);

  @override
  void paint(Canvas canvas, Size size) {
    final t = c.value;
    if (t <= 0 || t >= 1) return;
    final secs = t * duration.inMilliseconds / 1000;
    final o = origin.alongSize(size);
    final alpha = t > 0.7 ? (1 - t) / 0.3 : 1.0;
    final paint = Paint();
    for (final p in ps) {
      final k = (1 - exp(-2.6 * secs)) / 2.6;
      final x = o.dx + cos(p.angle) * p.speed * k;
      final y = o.dy + sin(p.angle) * p.speed * k + 0.5 * 760 * secs * secs;
      paint.color = p.color.withValues(alpha: alpha.clamp(0.0, 1.0));
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p.rot + p.spin * secs);
      if (p.circle) {
        canvas.drawCircle(Offset.zero, p.size / 2, paint);
      } else {
        canvas.drawRRect(
            RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.55), const Radius.circular(1.5)),
            paint);
      }
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => false;
}

// ---------------------------------------------------------------- countdown to midnight

class MidnightCountdown extends StatefulWidget {
  final TextStyle? style;
  const MidnightCountdown({super.key, this.style});

  @override
  State<MidnightCountdown> createState() => _MidnightCountdownState();
}

class _MidnightCountdownState extends State<MidnightCountdown> {
  Timer? _t;

  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(const Duration(seconds: 1), (_) {
      if (mounted) setState(() {});
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ar = context.isAr;
    final now = DateTime.now();
    final diff = DateTime(now.year, now.month, now.day + 1).difference(now);
    final h = diff.inHours, m = diff.inMinutes % 60, s = diff.inSeconds % 60;
    return Directionality(
      textDirection: TextDirection.ltr,
      child: Text('${Qz.two(h, ar)}:${Qz.two(m, ar)}:${Qz.two(s, ar)}', style: widget.style),
    );
  }
}
