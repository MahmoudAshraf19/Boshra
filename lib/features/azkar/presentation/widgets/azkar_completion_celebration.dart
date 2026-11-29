import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

enum AzkarKind { morning, evening, other }

/// Full-screen "well done" moment after the last dhikr of a category:
/// a glowing badge (sun for the morning, crescent for the evening, check otherwise),
/// a burst of confetti, slowly twinkling stars and a warm congratulation.
class AzkarCompletionCelebration {
  AzkarCompletionCelebration._();

  static AzkarKind kindOf(String categoryName) {
    final c = categoryName.toLowerCase();
    if (c.contains('صباح') || c.contains('morning')) return AzkarKind.morning;
    if (c.contains('مساء') || c.contains('evening')) return AzkarKind.evening;
    return AzkarKind.other;
  }

  static Future<void> show(BuildContext context, {required String categoryName, required bool ar}) {
    HapticFeedback.mediumImpact();
    return showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'close',
      barrierColor: Colors.black.withValues(alpha: 0.72),
      transitionDuration: const Duration(milliseconds: 350),
      pageBuilder: (_, __, ___) => _CelebrationView(kind: kindOf(categoryName), categoryName: categoryName, ar: ar),
      transitionBuilder: (_, anim, __, child) => FadeTransition(opacity: CurvedAnimation(parent: anim, curve: Curves.easeOut), child: child),
    );
  }
}

class _CelebrationView extends StatefulWidget {
  final AzkarKind kind;
  final String categoryName;
  final bool ar;
  const _CelebrationView({required this.kind, required this.categoryName, required this.ar});

  @override
  State<_CelebrationView> createState() => _CelebrationViewState();
}

class _CelebrationViewState extends State<_CelebrationView> with TickerProviderStateMixin {
  late final AnimationController _intro; // badge pop + confetti burst + text reveal (one shot)
  late final AnimationController _loop; // twinkling stars / glow pulse (repeats)
  late final List<_Particle> _particles;
  late final List<_Star> _stars;

  @override
  void initState() {
    super.initState();
    final rnd = math.Random(7);
    _particles = List.generate(70, (_) => _Particle.random(rnd));
    _stars = List.generate(26, (_) => _Star.random(rnd));
    _intro = AnimationController(vsync: this, duration: const Duration(milliseconds: 3200))..forward();
    _loop = AnimationController(vsync: this, duration: const Duration(seconds: 3))..repeat();
    // a second, softer haptic as the badge lands
    Future.delayed(const Duration(milliseconds: 650), () {
      if (mounted) HapticFeedback.lightImpact();
    });
  }

  @override
  void dispose() {
    _intro.dispose();
    _loop.dispose();
    super.dispose();
  }

  String t(String ar, String en) => widget.ar ? ar : en;

  List<Color> get _gradient => switch (widget.kind) {
        AzkarKind.morning => const [Color(0xFFFFD27D), Color(0xFFE9873A)],
        AzkarKind.evening => const [Color(0xFF8E7CC3), Color(0xFF3B2A6B)],
        AzkarKind.other => const [Color(0xFF9CC15C), Color(0xFF3F6B2A)],
      };

  Color get _glow => switch (widget.kind) {
        AzkarKind.morning => const Color(0xFFFFC857),
        AzkarKind.evening => const Color(0xFFB9A7F2),
        AzkarKind.other => const Color(0xFFB7E07A),
      };

  String get _title => switch (widget.kind) {
        AzkarKind.morning => t('تقبّل الله منك 🌅', 'May Allah accept it 🌅'),
        AzkarKind.evening => t('تقبّل الله منك 🌙', 'May Allah accept it 🌙'),
        AzkarKind.other => t('تقبّل الله منك 🤍', 'May Allah accept it 🤍'),
      };

  String get _subtitle => switch (widget.kind) {
        AzkarKind.morning => t('خلّصت أذكار الصباح كلها — يومك في حفظ الله ورعايته.', 'You finished all your morning adhkar — may your day be in Allah’s protection.'),
        AzkarKind.evening => t('خلّصت أذكار المساء كلها — ليلتك في حفظ الله وسكينته.', 'You finished all your evening adhkar — may your night be in Allah’s protection and peace.'),
        AzkarKind.other => t('خلّصت «${widget.categoryName}» كلها. ما شاء الله!', 'You finished all of “${widget.categoryName}”. Mashaa Allah!'),
      };

  String get _note => switch (widget.kind) {
        AzkarKind.morning => t('دوام القليل خير من انقطاع الكثير — نشوفك بكرة بإذن الله 🤍', 'Small and steady beats big and rare — see you tomorrow, in shaa Allah 🤍'),
        AzkarKind.evening => t('نوم هنيّ وليلة سعيدة — ونشوفك بكرة بإذن الله 🤍', 'Sleep well — see you tomorrow, in shaa Allah 🤍'),
        AzkarKind.other => t('جعلها الله في ميزان حسناتك 🤍', 'May Allah place it in your scales of good deeds 🤍'),
      };

  Widget _badge() {
    return SizedBox(
      width: 150,
      height: 150,
      child: Stack(alignment: Alignment.center, children: [
        // pulsing halo
        AnimatedBuilder(
          animation: _loop,
          builder: (_, __) {
            final p = 0.5 + 0.5 * math.sin(_loop.value * 2 * math.pi);
            return Container(
              width: 150,
              height: 150,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [BoxShadow(color: _glow.withValues(alpha: 0.35 + 0.25 * p), blurRadius: 40 + 24 * p, spreadRadius: 4 + 6 * p)],
              ),
            );
          },
        ),
        Container(
          width: 128,
          height: 128,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: _gradient),
            border: Border.all(color: Colors.white.withValues(alpha: 0.55), width: 3),
          ),
          child: Center(child: _icon()),
        ),
      ]),
    );
  }

  Widget _icon() {
    switch (widget.kind) {
      case AzkarKind.morning:
        return AnimatedBuilder(
          animation: _loop,
          builder: (_, __) => Transform.rotate(angle: _loop.value * 2 * math.pi, child: const Icon(Icons.wb_sunny_rounded, size: 70, color: Colors.white)),
        );
      case AzkarKind.evening:
        return const Icon(Icons.nightlight_round, size: 68, color: Colors.white);
      case AzkarKind.other:
        return const Icon(Icons.check_rounded, size: 76, color: Colors.white);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: widget.ar ? TextDirection.rtl : TextDirection.ltr,
      child: Material(
        type: MaterialType.transparency,
        child: Stack(children: [
          // twinkling stars (whole screen)
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _loop,
                builder: (_, __) => CustomPaint(painter: _StarsPainter(_stars, _loop.value, _glow)),
              ),
            ),
          ),
          // confetti burst from behind the badge
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedBuilder(
                animation: _intro,
                builder: (_, __) => CustomPaint(painter: _ConfettiPainter(_particles, _intro.value, _gradient)),
              ),
            ),
          ),
          Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 28),
              child: Column(mainAxisSize: MainAxisSize.min, children: [
                // badge pops in with a little overshoot
                AnimatedBuilder(
                  animation: _intro,
                  builder: (_, child) {
                    final v = Curves.elasticOut.transform((_intro.value / 0.35).clamp(0.0, 1.0));
                    return Transform.scale(scale: v, child: child);
                  },
                  child: _badge(),
                ),
                const SizedBox(height: 28),
                _reveal(0.30, 0.55, Text(_title, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.bold, height: 1.3))),
                const SizedBox(height: 12),
                _reveal(0.42, 0.67, Text(_subtitle, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white, fontSize: 17, height: 1.6))),
                const SizedBox(height: 10),
                _reveal(0.52, 0.77, Text(_note, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, fontSize: 14, height: 1.6))),
                const SizedBox(height: 30),
                _reveal(
                  0.62,
                  0.9,
                  SizedBox(
                    width: 220,
                    height: 50,
                    child: FilledButton(
                      style: FilledButton.styleFrom(backgroundColor: Colors.white, foregroundColor: Colors.black87, shape: const StadiumBorder()),
                      onPressed: () => Navigator.of(context).pop(),
                      child: Text(t('الحمد لله', 'Alhamdulillah'), style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ),
              ]),
            ),
          ),
        ]),
      ),
    );
  }

  /// Fades + slides a child up while the intro animation is between [from] and [to] (0..1).
  Widget _reveal(double from, double to, Widget child) {
    return AnimatedBuilder(
      animation: _intro,
      builder: (_, c) {
        final v = Curves.easeOutCubic.transform(((_intro.value - from) / (to - from)).clamp(0.0, 1.0));
        return Opacity(opacity: v, child: Transform.translate(offset: Offset(0, 18 * (1 - v)), child: c));
      },
      child: child,
    );
  }
}

// ---------------------------------------------------------------- confetti

class _Particle {
  final double angle; // launch direction (radians)
  final double speed; // launch speed (fraction of screen height / second)
  final double size;
  final double spin;
  final int color; // index into the palette
  final int shape; // 0 rect, 1 circle, 2 star
  const _Particle(this.angle, this.speed, this.size, this.spin, this.color, this.shape);

  factory _Particle.random(math.Random r) => _Particle(
        // mostly upward, fanning out
        -math.pi / 2 + (r.nextDouble() - 0.5) * math.pi * 1.5,
        0.45 + r.nextDouble() * 0.75,
        6 + r.nextDouble() * 9,
        (r.nextDouble() - 0.5) * 12,
        r.nextInt(5),
        r.nextInt(3),
      );
}

class _ConfettiPainter extends CustomPainter {
  final List<_Particle> ps;
  final double progress; // 0..1 over the 3.2 s intro
  final List<Color> theme;
  _ConfettiPainter(this.ps, this.progress, this.theme);

  static const _palette = [Color(0xFFFFD166), Color(0xFFFFFFFF), Color(0xFF9CC15C), Color(0xFFE76F51), Color(0xFF8ECAE6)];

  @override
  void paint(Canvas canvas, Size size) {
    if (progress <= 0 || progress >= 1) return;
    // the burst starts as the badge lands (≈ 0.12) and lasts ~2.4 s
    final life = ((progress - 0.12) / 0.75).clamp(0.0, 1.0);
    if (life <= 0) return;
    final seconds = life * 2.4;
    final origin = Offset(size.width / 2, size.height * 0.40);
    final paint = Paint();
    for (final p in ps) {
      final vx = math.cos(p.angle) * p.speed * size.height;
      final vy = math.sin(p.angle) * p.speed * size.height;
      final x = origin.dx + vx * seconds * 0.9;
      final y = origin.dy + vy * seconds + 0.5 * size.height * 0.9 * seconds * seconds; // gravity
      final fade = life < 0.7 ? 1.0 : (1 - (life - 0.7) / 0.3);
      paint.color = (p.color == 0 ? theme.first : _palette[p.color]).withValues(alpha: fade.clamp(0.0, 1.0));
      canvas.save();
      canvas.translate(x, y);
      canvas.rotate(p.spin * seconds);
      switch (p.shape) {
        case 0:
          canvas.drawRRect(RRect.fromRectAndRadius(Rect.fromCenter(center: Offset.zero, width: p.size, height: p.size * 0.5), const Radius.circular(2)), paint);
        case 1:
          canvas.drawCircle(Offset.zero, p.size * 0.35, paint);
        default:
          canvas.drawPath(_star(p.size * 0.6), paint);
      }
      canvas.restore();
    }
  }

  static Path _star(double r) {
    final path = Path();
    for (var i = 0; i < 10; i++) {
      final rad = i.isEven ? r : r * 0.45;
      final a = -math.pi / 2 + i * math.pi / 5;
      final pt = Offset(math.cos(a) * rad, math.sin(a) * rad);
      i == 0 ? path.moveTo(pt.dx, pt.dy) : path.lineTo(pt.dx, pt.dy);
    }
    return path..close();
  }

  @override
  bool shouldRepaint(_ConfettiPainter old) => old.progress != progress;
}

// ---------------------------------------------------------------- stars

class _Star {
  final double x, y, size, phase;
  const _Star(this.x, this.y, this.size, this.phase);
  factory _Star.random(math.Random r) => _Star(r.nextDouble(), r.nextDouble(), 2 + r.nextDouble() * 3.5, r.nextDouble());
}

class _StarsPainter extends CustomPainter {
  final List<_Star> stars;
  final double t; // 0..1 looping
  final Color color;
  _StarsPainter(this.stars, this.t, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint();
    for (final s in stars) {
      final tw = 0.5 + 0.5 * math.sin((t + s.phase) * 2 * math.pi);
      paint.color = Colors.white.withValues(alpha: 0.15 + 0.6 * tw);
      final c = Offset(s.x * size.width, s.y * size.height);
      canvas.drawCircle(c, s.size * (0.6 + 0.5 * tw), paint);
      if (s.size > 4) {
        // little sparkle cross on the bigger ones
        paint
          ..color = color.withValues(alpha: 0.35 * tw)
          ..strokeWidth = 1.2;
        canvas.drawLine(c.translate(-s.size * 2, 0), c.translate(s.size * 2, 0), paint);
        canvas.drawLine(c.translate(0, -s.size * 2), c.translate(0, s.size * 2), paint);
      }
    }
  }

  @override
  bool shouldRepaint(_StarsPainter old) => old.t != t;
}
