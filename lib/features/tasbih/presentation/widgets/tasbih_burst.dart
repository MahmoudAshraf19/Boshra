import 'dart:math' as math;
import 'package:flutter/material.dart';

/// A burst of golden sparkles that plays each time [trigger] changes. Never blocks touches.
class TsbBurst extends StatefulWidget {
  final int trigger;
  final List<Color> colors;
  const TsbBurst({super.key, required this.trigger, required this.colors});

  @override
  State<TsbBurst> createState() => _TsbBurstState();
}

class _P {
  final double angle, speed, size, spin, phase;
  final int kind; // 0 sparkle · 1 dot · 2 diamond
  final Color color;
  const _P(this.angle, this.speed, this.size, this.spin, this.phase, this.kind, this.color);
}

class _TsbBurstState extends State<TsbBurst> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 2000));
  final _rnd = math.Random();
  List<_P> _ps = const [];

  @override
  void didUpdateWidget(TsbBurst old) {
    super.didUpdateWidget(old);
    if (old.trigger != widget.trigger) {
      _spawn();
      _c.forward(from: 0);
    }
  }

  void _spawn() {
    final cols = widget.colors.isEmpty ? [const Color(0xFFE9C46A)] : widget.colors;
    _ps = List.generate(72, (i) {
      final a = _rnd.nextDouble() * math.pi * 2;
      return _P(
        a,
        140 + _rnd.nextDouble() * 420,
        4 + _rnd.nextDouble() * 9,
        (_rnd.nextDouble() - 0.5) * 8,
        _rnd.nextDouble() * math.pi * 2,
        _rnd.nextInt(3),
        cols[_rnd.nextInt(cols.length)],
      );
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      child: RepaintBoundary(
        child: CustomPaint(size: Size.infinite, painter: _BurstPainter(_c, () => _ps)),
      ),
    );
  }
}

class _BurstPainter extends CustomPainter {
  final AnimationController anim;
  final List<_P> Function() particles;
  _BurstPainter(this.anim, this.particles) : super(repaint: anim);

  static const _g = 480.0; // gravity, px/s²
  static const _life = 2.0; // seconds

  @override
  void paint(Canvas canvas, Size size) {
    final t = anim.value;
    if (t <= 0 || t >= 1) return;
    final ps = particles();
    if (ps.isEmpty) return;
    final sec = t * _life;
    final origin = Offset(size.width / 2, size.height * 0.42);
    final fade = t < 0.6 ? 1.0 : (1 - (t - 0.6) / 0.4);
    for (final p in ps) {
      // ease-out travel, then gravity pulls the sparkles down
      final travel = 1 - math.pow(1 - math.min(1.0, sec / 0.9), 2);
      final dx = math.cos(p.angle) * p.speed * 0.9 * travel;
      final dy = math.sin(p.angle) * p.speed * 0.9 * travel + 0.5 * _g * sec * sec * 0.35;
      final pos = origin + Offset(dx, dy);
      final twinkle = 0.65 + 0.35 * math.sin(sec * 9 + p.phase);
      final paint = Paint()..color = p.color.withValues(alpha: (fade * twinkle).clamp(0.0, 1.0).toDouble());
      canvas.save();
      canvas.translate(pos.dx, pos.dy);
      canvas.rotate(p.phase + p.spin * sec);
      switch (p.kind) {
        case 0:
          canvas.drawPath(_spark(p.size), paint);
        case 1:
          canvas.drawCircle(Offset.zero, p.size * 0.35, paint);
        default:
          canvas.drawPath(
            Path()
              ..moveTo(0, -p.size * 0.6)
              ..lineTo(p.size * 0.38, 0)
              ..lineTo(0, p.size * 0.6)
              ..lineTo(-p.size * 0.38, 0)
              ..close(),
            paint,
          );
      }
      canvas.restore();
    }
  }

  Path _spark(double r) {
    final path = Path();
    for (var i = 0; i < 8; i++) {
      final a = i * math.pi / 4;
      final rad = i.isEven ? r : r * 0.34;
      final x = math.cos(a) * rad;
      final y = math.sin(a) * rad;
      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }
    return path..close();
  }

  @override
  bool shouldRepaint(_BurstPainter old) => false;
}
