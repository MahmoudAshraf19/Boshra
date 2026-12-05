import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../core/season/season_service.dart';
import '../../../core/theme/season_theme.dart';
import '../data/rajab_store.dart';
import 'rajab_sky.dart';
import 'rajab_widgets.dart';

/// Wraps the whole app. When [SeasonProvider.introPending] it lays the "the crescent of Rajab appeared"
/// scene over everything (once per year in real mode; on every cold start while [SeasonConfig.alwaysOn]).
/// It is an overlay, not a route, so it works from any screen and at the very moment Maghrib arrives.
class RajabIntroHost extends StatefulWidget {
  final Widget child;
  const RajabIntroHost({super.key, required this.child});

  @override
  State<RajabIntroHost> createState() => _RajabIntroHostState();
}

class _RajabIntroHostState extends State<RajabIntroHost> {
  bool _ready = false;
  Timer? _t;

  @override
  void initState() {
    super.initState();
    // let the first frame / splash settle before the scene starts
    _t = Timer(const Duration(milliseconds: 350), () {
      if (mounted) setState(() => _ready = true);
    });
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final season = context.watch<SeasonProvider>();
    final show = _ready && season.introPending;
    return Stack(
      textDirection: Directionality.maybeOf(context) ?? TextDirection.ltr,
      children: [
        widget.child,
        if (show)
          Positioned.fill(
            child: Material(
              color: Colors.transparent,
              child: RajabIntroScene(onDone: season.markIntroSeen),
            ),
          ),
      ],
    );
  }
}

/// ~4 s: night fades in → stars → a thin new crescent rises → "هلّ هلال" + the title → fades out.
/// Tap anywhere to skip.
class RajabIntroScene extends StatefulWidget {
  final VoidCallback onDone;
  const RajabIntroScene({super.key, required this.onDone});

  @override
  State<RajabIntroScene> createState() => _RajabIntroSceneState();
}

class _RajabIntroSceneState extends State<RajabIntroScene> with SingleTickerProviderStateMixin {
  late final AnimationController _c;
  bool _done = false;

  @override
  void initState() {
    super.initState();
    _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 4000))
      ..addStatusListener((s) {
        if (s == AnimationStatus.completed) _finish();
      })
      ..forward();
  }

  void _finish() {
    if (_done) return;
    _done = true;
    widget.onDone();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  static double _seg(double t, double a, double b) => ((t - a) / (b - a)).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    const p = SeasonPalette.rajab;
    final info = context.watch<SeasonProvider>().info;
    return Semantics(
      button: true,
      label: rj(context, 'هلّ هلال رجب، اضغط للمتابعة', 'The crescent of Rajab has appeared, tap to continue'),
      child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        _c.stop();
        _finish();
      },
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, _) {
          final t = _c.value;
          final fadeIn = _seg(t, 0.0, 0.08);
          final fadeOut = 1 - _seg(t, 0.88, 1.0);
          final alpha = math.min(fadeIn, fadeOut);
          final title = Curves.easeOutCubic.transform(_seg(t, 0.36, 0.58));
          final sub = Curves.easeOut.transform(_seg(t, 0.50, 0.70));
          return Opacity(
            opacity: alpha,
            child: Stack(
              fit: StackFit.expand,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [p.ink, p.indigo, Color.lerp(p.indigo, p.teal, 0.55)!]),
                  ),
                ),
                const RajabSky(stars: 90, crescent: false, tint: true, moonFraction: 0.07),
                CustomPaint(painter: _RisingMoonPainter(t)),
                Align(
                  alignment: const Alignment(0, 0.42),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 28),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Opacity(
                          opacity: sub,
                          child: Text(
                            rj(context, 'هلّ هلال', 'The crescent of'),
                            style: TextStyle(color: p.mist, fontSize: 20, letterSpacing: 0.4, fontWeight: FontWeight.w500, decoration: TextDecoration.none),
                          ),
                        ),
                        const SizedBox(height: 4),
                        Opacity(
                          opacity: title,
                          child: Transform.scale(scale: 0.86 + 0.14 * title, child: RajabTitle(rj(context, 'رجب', 'Rajab'), size: 96)),
                        ),
                        const SizedBox(height: 8),
                        Opacity(
                          opacity: sub,
                          child: Text(
                            rj(context, '${rjN(context, info.hijriYear)} هـ · من الأشهر الحُرم', '${info.hijriYear} AH · a sacred month'),
                            style: TextStyle(color: p.gold, fontSize: 15, fontWeight: FontWeight.w700, decoration: TextDecoration.none),
                          ),
                        ),
                        const SizedBox(height: 14),
                        Opacity(
                          opacity: sub * 0.9,
                          child: Text(
                            rj(context, 'اللهم أهلّه علينا باليُمن والإيمان', 'O Allah, let it begin upon us with blessing and faith'),
                            textAlign: TextAlign.center,
                            style: TextStyle(color: p.mist.withValues(alpha: 0.85), fontSize: 14, height: 1.5, decoration: TextDecoration.none),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                SafeArea(
                  child: Align(
                    alignment: AlignmentDirectional.topEnd,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Container(
                        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withValues(alpha: 0.10),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(color: Colors.white.withValues(alpha: 0.16)),
                        ),
                        child: Text(rj(context, 'تخطَّ', 'Skip'),
                            style: TextStyle(color: p.mist, fontSize: 13, fontWeight: FontWeight.w700, decoration: TextDecoration.none)),
                      ),
                    ),
                  ),
                ),
                Align(
                  alignment: const Alignment(0, 0.94),
                  child: Opacity(
                    opacity: 0.45,
                    child: Text(rj(context, 'اضغط للمتابعة', 'Tap to continue'),
                        style: TextStyle(color: p.mist, fontSize: 12, decoration: TextDecoration.none)),
                  ),
                ),
              ],
            ),
          );
        },
      ),
      ),
    );
  }
}

/// A thin new crescent that climbs out of the horizon with a golden glow.
class _RisingMoonPainter extends CustomPainter {
  final double t;
  _RisingMoonPainter(this.t);

  @override
  void paint(Canvas canvas, Size s) {
    const p = SeasonPalette.rajab;
    final q = Curves.easeOutCubic.transform(((t - 0.08) / 0.50).clamp(0.0, 1.0));
    final r = math.min(s.width, s.height) * 0.12;
    final start = Offset(s.width * 0.22, s.height * 0.70);
    final end = Offset(s.width * 0.5, s.height * 0.27);
    final c = Offset.lerp(start, end, q)!.translate(0, -math.sin(q * math.pi) * s.height * 0.05);
    paintPhaseMoon(canvas, c, r, 0.07, p, breathe: 0.9 + 0.1 * math.sin(t * math.pi * 10), opacity: ((t - 0.06) / 0.14).clamp(0.0, 1.0));
  }

  @override
  bool shouldRepaint(covariant _RisingMoonPainter old) => old.t != t;
}
