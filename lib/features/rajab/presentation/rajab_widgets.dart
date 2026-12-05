import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../../core/season/season_service.dart';
import '../../../core/theme/season_theme.dart';
import '../data/rajab_store.dart';

/// Display font of the month title. Add the Diwani font file to the app under this family name;
/// until then Flutter falls back to Amiri / the app font, so nothing breaks.
const String kRajabTitleFont = 'RajabDiwani';
const List<String> kRajabTitleFallback = ['Amiri', 'IBMPlexSansArabic'];

/// True when the system asks to reduce animations.
bool rjReduceMotion(BuildContext c) => MediaQuery.maybeOf(c)?.disableAnimations ?? false;

/// Number formatter: Arabic-Indic digits in Arabic, Latin digits otherwise.
String rjN(BuildContext c, num n) {
  final s = '$n';
  if (!rjAr(c)) return s;
  const d = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];
  final b = StringBuffer();
  for (final ch in s.split('')) {
    final i = ch.codeUnitAt(0) - 48;
    b.write(i >= 0 && i <= 9 ? d[i] : ch);
  }
  return b.toString();
}

// ====================================================================== basic pieces

/// "رجب" in calligraphic Diwani with a gold gradient and a soft glow.
class RajabTitle extends StatelessWidget {
  final String text;
  final double size;
  const RajabTitle(this.text, {super.key, this.size = 40});

  @override
  Widget build(BuildContext context) {
    const p = SeasonPalette.rajab;
    return ShaderMask(
      shaderCallback: (r) => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFFFF8E1), Color(0xFFF2D48A), Color(0xFFD9A441)],
      ).createShader(r),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: kRajabTitleFont,
          fontFamilyFallback: kRajabTitleFallback,
          fontSize: size,
          height: 1.15,
          fontWeight: FontWeight.w700,
          color: Colors.white,
          shadows: [Shadow(color: p.gold.withValues(alpha: 0.5), blurRadius: size * 0.45)],
        ),
      ),
    );
  }
}

/// Big gold number with a soft glow.
class GoldNumber extends StatelessWidget {
  final String text;
  final double size;
  const GoldNumber(this.text, {super.key, this.size = 56});

  @override
  Widget build(BuildContext context) {
    const p = SeasonPalette.rajab;
    return ShaderMask(
      shaderCallback: (r) => const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [Color(0xFFFFF3CF), Color(0xFFF2D48A), Color(0xFFD9A441)],
      ).createShader(r),
      child: Text(
        text,
        style: TextStyle(
          fontSize: size,
          height: 1.0,
          fontWeight: FontWeight.w800,
          color: Colors.white,
          shadows: [Shadow(color: p.gold.withValues(alpha: 0.45), blurRadius: 18)],
        ),
      ),
    );
  }
}

/// Gentle press feedback (scale down) for anything tappable.
class RajabPressable extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final double scale;
  const RajabPressable({super.key, required this.child, this.onTap, this.scale = 0.97});

  @override
  State<RajabPressable> createState() => _RajabPressableState();
}

class _RajabPressableState extends State<RajabPressable> {
  bool _down = false;

  void _set(bool v) {
    if (_down != v && mounted) setState(() => _down = v);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: widget.onTap == null ? null : (_) => _set(true),
      onTapUp: (_) => _set(false),
      onTapCancel: () => _set(false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _down ? widget.scale : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: widget.child,
      ),
    );
  }
}

/// Night-glass surface: a hairline gradient border (lit from the top corner) around a deep, readable fill.
/// No blur on purpose, so long scrolling pages stay smooth on mid-range phones.
class RajabGlass extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final bool highlight;
  final List<Color>? fill;
  const RajabGlass({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 24,
    this.highlight = false,
    this.fill,
  });

  @override
  Widget build(BuildContext context) {
    const p = SeasonPalette.rajab;
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            (highlight ? p.gold : Colors.white).withValues(alpha: highlight ? 0.50 : 0.20),
            Colors.white.withValues(alpha: 0.03),
          ],
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.all(1),
        child: DecoratedBox(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(radius - 1),
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: fill ?? [p.indigo.withValues(alpha: 0.62), p.ink.withValues(alpha: 0.88)],
            ),
          ),
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

/// Section title used above a block of content.
class RajabSectionHeader extends StatelessWidget {
  final String title;
  final String? subtitle;
  final IconData icon;
  final Widget? trailing;
  const RajabSectionHeader({super.key, required this.title, required this.icon, this.subtitle, this.trailing});

  @override
  Widget build(BuildContext context) {
    const p = SeasonPalette.rajab;
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(shape: BoxShape.circle, color: p.gold.withValues(alpha: 0.13), border: Border.all(color: p.gold.withValues(alpha: 0.3))),
          child: Icon(icon, color: p.gold, size: 19),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(top: 1),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(color: p.mist, fontSize: 17.5, fontWeight: FontWeight.w800, height: 1.25)),
                if (subtitle != null) ...[
                  const SizedBox(height: 4),
                  Text(subtitle!, style: TextStyle(color: p.mist.withValues(alpha: 0.72), fontSize: 12.5, height: 1.5)),
                ],
              ],
            ),
          ),
        ),
        if (trailing != null) trailing!,
      ],
    );
  }
}

// ====================================================================== countdown ring

/// The hero of the screen: the road from Rajab 1 to Ramadan 1 drawn as a ring, a glowing crescent
/// travelling along it ("today"), a mark where Sha'ban begins and the days left in the middle.
class CountdownRing extends StatelessWidget {
  final SeasonInfo info;
  final double size;
  const CountdownRing({super.key, required this.info, this.size = 236});

  @override
  Widget build(BuildContext context) {
    const p = SeasonPalette.rajab;
    final reduce = rjReduceMotion(context);
    return Semantics(
      label: rj(context, '${rjN(context, info.daysToRamadan)} يومًا حتى رمضان', '${info.daysToRamadan} days until Ramadan'),
      child: ExcludeSemantics(
        child: SizedBox(
          width: size,
          height: size,
          child: TweenAnimationBuilder<double>(
            tween: Tween(begin: 0, end: info.roadProgress),
            duration: reduce ? Duration.zero : const Duration(milliseconds: 1400),
            curve: Curves.easeOutCubic,
            builder: (_, v, child) => CustomPaint(painter: _RingPainter(v, info.shabanMark, v >= info.shabanMark - 0.001), child: child),
            child: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  GoldNumber(rjN(context, info.daysToRamadan), size: 78),
                  const SizedBox(height: 6),
                  Text(
                    rj(context, 'يومًا حتى رمضان', 'days until Ramadan'),
                    style: TextStyle(color: p.mist, fontSize: 14.5, fontWeight: FontWeight.w600),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress, mark;
  final bool shabanReached;
  _RingPainter(this.progress, this.mark, this.shabanReached);

  @override
  void paint(Canvas canvas, Size s) {
    const p = SeasonPalette.rajab;
    final c = s.center(Offset.zero);
    final r = s.width / 2 - 18;
    final rect = Rect.fromCircle(center: c, radius: r);

    // inner glow
    canvas.drawCircle(
      c,
      r,
      Paint()..shader = RadialGradient(colors: [p.teal.withValues(alpha: 0.24), p.teal.withValues(alpha: 0)]).createShader(rect),
    );

    // 30 tiny day ticks inside the ring
    final tick = Paint()
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round;
    for (var i = 0; i < 30; i++) {
      final f = i / 30;
      final a = -math.pi / 2 + f * 2 * math.pi;
      tick.color = f <= progress ? p.gold.withValues(alpha: 0.55) : Colors.white.withValues(alpha: 0.10);
      canvas.drawLine(c + Offset(math.cos(a), math.sin(a)) * (r - 15), c + Offset(math.cos(a), math.sin(a)) * (r - 10), tick);
    }

    // track
    canvas.drawCircle(
      c,
      r,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 6
        ..color = Colors.white.withValues(alpha: 0.12),
    );

    // progress arc
    if (progress > 0.004) {
      canvas.drawArc(
        rect,
        -math.pi / 2,
        2 * math.pi * progress,
        false,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 6
          ..strokeCap = StrokeCap.round
          ..shader = SweepGradient(
            startAngle: 0,
            endAngle: 2 * math.pi * math.max(progress, 0.05),
            colors: [p.teal, p.gold],
            transform: const GradientRotation(-math.pi / 2),
          ).createShader(rect),
      );
    }

    // Sha'ban mark
    final sa = -math.pi / 2 + 2 * math.pi * mark;
    final sp = c + Offset(math.cos(sa), math.sin(sa)) * r;
    canvas.drawCircle(sp, 5.5, Paint()..color = shabanReached ? p.gold : const Color(0xFF2A3566));
    canvas.drawCircle(
      sp,
      5.5,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5
        ..color = shabanReached ? const Color(0xFFFFF3CF) : Colors.white.withValues(alpha: 0.4),
    );

    // today: glowing crescent on the arc
    final ta = -math.pi / 2 + 2 * math.pi * progress;
    final tp = c + Offset(math.cos(ta), math.sin(ta)) * r;
    canvas.drawCircle(
      tp,
      22,
      Paint()..shader = RadialGradient(colors: [p.gold.withValues(alpha: 0.6), p.gold.withValues(alpha: 0)]).createShader(Rect.fromCircle(center: tp, radius: 22)),
    );
    final moon = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: tp, radius: 10)),
      Path()..addOval(Rect.fromCircle(center: tp.translate(4.2, -1.6), radius: 8.6)),
    );
    canvas.drawPath(moon, Paint()..color = const Color(0xFFFFF3CF));
  }

  @override
  bool shouldRepaint(covariant _RingPainter o) => o.progress != progress || o.mark != mark || o.shabanReached != shabanReached;
}

// ====================================================================== road (linear)

/// Rajab ─── Sha'ban ─── Ramadan, with a glowing moon at "today".
class RoadToRamadan extends StatelessWidget {
  final SeasonInfo info;
  final bool compact;
  const RoadToRamadan({super.key, required this.info, this.compact = false});

  @override
  Widget build(BuildContext context) {
    const p = SeasonPalette.rajab;
    final h = compact ? 46.0 : 62.0;
    TextStyle ls(bool on) => TextStyle(
          fontSize: compact ? 11 : 12.5,
          fontWeight: on ? FontWeight.w800 : FontWeight.w500,
          color: on ? p.gold : p.mist.withValues(alpha: 0.75),
        );
    return SizedBox(
      height: h,
      child: Stack(
        children: [
          Positioned.fill(
            child: CustomPaint(painter: _RoadPainter(info.roadProgress, info.shabanMark, compact, Directionality.of(context) == TextDirection.rtl)),
          ),
          Align(alignment: AlignmentDirectional.bottomStart, child: Text(rj(context, 'رجب', 'Rajab'), style: ls(true))),
          Align(
            alignment: AlignmentDirectional(info.shabanMark * 2 - 1, 1),
            child: Text(rj(context, 'شعبان', 'Sha‘ban'), style: ls(false)),
          ),
          Align(alignment: AlignmentDirectional.bottomEnd, child: Text(rj(context, 'رمضان', 'Ramadan'), style: ls(false))),
        ],
      ),
    );
  }
}

class _RoadPainter extends CustomPainter {
  final double progress, mark;
  final bool compact;
  final bool rtl;
  _RoadPainter(this.progress, this.mark, this.compact, this.rtl);

  @override
  void paint(Canvas canvas, Size s) {
    const p = SeasonPalette.rajab;
    final y = compact ? 12.0 : 18.0;
    const pad = 8.0;
    final x0 = pad, x1 = s.width - pad;
    double xAt(double f) => rtl ? x1 - (x1 - x0) * f : x0 + (x1 - x0) * f;
    final track = Paint()
      ..color = Colors.white.withValues(alpha: 0.16)
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(x0, y), Offset(x1, y), track);
    final start = Offset(xAt(0), y);
    final cur = Offset(xAt(progress), y);
    canvas.drawLine(
      start,
      cur,
      Paint()
        ..strokeWidth = 4
        ..strokeCap = StrokeCap.round
        ..shader = LinearGradient(colors: [p.teal, p.gold]).createShader(Rect.fromPoints(start, cur + const Offset(1, 1))),
    );
    for (final f in [0.0, mark, 1.0]) {
      final c = Offset(xAt(f), y);
      final reached = f <= progress + 0.001;
      canvas.drawCircle(c, 6, Paint()..color = reached ? p.gold : const Color(0xFF2A3566));
      canvas.drawCircle(
        c,
        6,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5
          ..color = reached ? const Color(0xFFFFF3CF) : Colors.white.withValues(alpha: 0.35),
      );
    }
    canvas.drawCircle(
      cur,
      15,
      Paint()..shader = RadialGradient(colors: [p.gold.withValues(alpha: 0.55), p.gold.withValues(alpha: 0)]).createShader(Rect.fromCircle(center: cur, radius: 15)),
    );
    final moon = Path.combine(
      PathOperation.difference,
      Path()..addOval(Rect.fromCircle(center: cur, radius: 8)),
      Path()..addOval(Rect.fromCircle(center: cur.translate(rtl ? -3.6 : 3.6, -1.4), radius: 7)),
    );
    canvas.drawPath(moon, Paint()..color = const Color(0xFFFFF3CF));
  }

  @override
  bool shouldRepaint(covariant _RoadPainter o) => o.progress != progress || o.mark != mark || o.rtl != rtl;
}

// ====================================================================== season tree

/// The season tree. It grows continuously with the deeds the user ticks: trunk first, then each level
/// of branches stretches out, leaves follow, and at the end it blossoms and bears golden fruit.
class SeasonTree extends StatefulWidget {
  final double growth; // 0..1
  final double height;
  const SeasonTree({super.key, required this.growth, this.height = 200});

  @override
  State<SeasonTree> createState() => _SeasonTreeState();
}

class _SeasonTreeState extends State<SeasonTree> with SingleTickerProviderStateMixin {
  late final AnimationController _c;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(seconds: 9));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (rjReduceMotion(context)) {
      _c.stop();
    } else if (!_c.isAnimating) {
      _c.repeat();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: widget.growth),
        duration: rjReduceMotion(context) ? Duration.zero : const Duration(milliseconds: 1100),
        curve: Curves.easeOutCubic,
        builder: (_, g, __) => CustomPaint(
          size: Size(double.infinity, widget.height),
          painter: _TreePainter(g, _c),
        ),
      ),
    );
  }
}

class _Tip {
  final Offset pos;
  final double scale;
  final int id;
  final bool last;
  const _Tip(this.pos, this.scale, this.id, this.last);
}

class _TreePainter extends CustomPainter {
  final double g;
  final Animation<double> anim;
  _TreePainter(this.g, this.anim) : super(repaint: anim);

  static const _levels = 4;
  static const _bark = Color(0xFF9C7A55);
  static const _barkLight = Color(0xFFC9A57A);
  final List<_Tip> _tips = [];
  final Paint _line = Paint()..strokeCap = StrokeCap.round;
  final Paint _fill = Paint();

  double get t => anim.value;

  /// deterministic pseudo-random in 0..1 for a branch id, so the tree keeps its shape while it grows
  static double _rnd(int id) {
    final x = math.sin(id * 12.9898 + 78.233) * 43758.5453;
    return x - x.floorToDouble();
  }

  /// how much of level [d] has grown (0..1)
  double _k(int d) => Curves.easeOutCubic.transform((g * 5.0 - d).clamp(0.0, 1.0));

  @override
  void paint(Canvas canvas, Size s) {
    const p = SeasonPalette.rajab;
    final base = Offset(s.width / 2, s.height * 0.9);

    canvas.drawCircle(
      Offset(s.width / 2, s.height * 0.55),
      s.height * 0.5,
      Paint()
        ..shader = RadialGradient(colors: [p.teal.withValues(alpha: 0.28), p.teal.withValues(alpha: 0)])
            .createShader(Rect.fromCircle(center: Offset(s.width / 2, s.height * 0.55), radius: s.height * 0.5)),
    );
    canvas.drawOval(
      Rect.fromCenter(center: base.translate(0, 4), width: s.width * 0.5, height: s.height * 0.12),
      Paint()..color = const Color(0xFF0E1740),
    );
    canvas.drawOval(
      Rect.fromCenter(center: base.translate(0, 2), width: s.width * 0.34, height: s.height * 0.07),
      Paint()..color = const Color(0xFF263A7A),
    );

    if (g < 0.02) {
      final pulse = 0.8 + 0.2 * math.sin(t * 2 * math.pi * 3);
      canvas.drawCircle(base.translate(0, -6), 22 * pulse, Paint()..color = p.gold.withValues(alpha: 0.18));
      canvas.drawOval(Rect.fromCenter(center: base.translate(0, -6), width: 14, height: 20), Paint()..color = p.gold);
      return;
    }

    _tips.clear();
    final trunk = s.height * 0.40;
    _branch(canvas, base, -math.pi / 2, trunk, math.min(s.width, s.height * 1.3) * 0.03, 0, 1);

    final u = math.min(s.width, s.height * 1.3);
    final leafR = u * 0.034 * (0.65 + g * 0.7);
    final blossom = ((g - 0.45) / 0.2).clamp(0.0, 1.0);
    final fruit = ((g - 0.8) / 0.2).clamp(0.0, 1.0);

    for (var i = 0; i < _tips.length; i++) {
      final tip = _tips[i];
      final lr = leafR * tip.scale;
      for (var k = 0; k < 5; k++) {
        final a = k * 2 * math.pi / 5 + tip.id;
        final o = tip.pos + Offset(math.cos(a), math.sin(a)) * lr * 0.8;
        _fill.color = Color.lerp(const Color(0xFF2E9C8A), const Color(0xFF8FD67A), (k + i) % 5 / 5)!.withValues(alpha: 0.9);
        canvas.drawCircle(o, lr, _fill);
      }
      if (!tip.last) continue;
      if (blossom > 0) {
        _fill.color = const Color(0xFFFFF3CF).withValues(alpha: blossom);
        canvas.drawCircle(tip.pos + Offset(lr * 0.4, -lr * 0.5), lr * 0.36 * blossom, _fill);
      }
      if (fruit > 0 && i.isEven) {
        final f = tip.pos + Offset(-lr * 0.2, lr * 1.1);
        _fill.color = p.gold.withValues(alpha: 0.30 * fruit);
        canvas.drawCircle(f, lr * 1.2 * fruit, _fill);
        _fill.color = p.gold;
        canvas.drawCircle(f, lr * 0.62 * fruit, _fill);
        _fill.color = Colors.white.withValues(alpha: 0.8 * fruit);
        canvas.drawCircle(f.translate(-lr * 0.15, -lr * 0.15), lr * 0.2 * fruit, _fill);
      }
    }
  }

  void _branch(Canvas canvas, Offset from, double angle, double len, double width, int depth, int id) {
    final k = _k(depth);
    if (k <= 0) return;
    final sway = math.sin(t * 2 * math.pi + depth * 0.7 + id * 0.3) * 0.03 * (depth + 1);
    final a = angle + sway;
    final to = from + Offset(math.cos(a), math.sin(a)) * (len * k);
    _line
      ..color = Color.lerp(_bark, _barkLight, depth / 3)!
      ..strokeWidth = math.max(1.4, width * (0.6 + 0.4 * k));
    canvas.drawLine(from, to, _line);

    final last = depth == _levels - 1;
    final next = last ? 0.0 : _k(depth + 1);
    // leaves on every tip, handing over to the children as they grow
    final leaf = last ? k : 0.55 * k * (1 - next);
    if (depth >= 1 && leaf > 0.02) _tips.add(_Tip(to, leaf, id, last));
    if (last) return;

    final spread = 0.42 + _rnd(id * 3 + 1) * 0.28;
    _branch(canvas, to, a - spread, len * (0.70 + _rnd(id * 3 + 2) * 0.08), width * 0.66, depth + 1, id * 3 + 1);
    _branch(canvas, to, a + spread, len * (0.70 + _rnd(id * 3 + 3) * 0.08), width * 0.66, depth + 1, id * 3 + 2);
    if (depth == 0) {
      _branch(canvas, to, a + (_rnd(id * 3 + 3) - 0.5) * 0.2, len * 0.6, width * 0.6, depth + 1, id * 3 + 3);
    }
  }

  @override
  bool shouldRepaint(covariant _TreePainter o) => o.g != g || o.anim != anim;
}
