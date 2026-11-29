import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../data/journey_model.dart';

/// Accent colour of each era (chips, chart, counter card).
Color journeyEraColor(JourneyEra e) => switch (e) {
      JourneyEra.makkah => const Color(0xFFB5651D),
      JourneyEra.hijra => const Color(0xFF2E7A4A),
      JourneyEra.madinah => const Color(0xFF2A6FA8),
      JourneyEra.rashidun => const Color(0xFF7A4AA8),
      JourneyEra.ages => const Color(0xFFC99A2E),
    };

/// Growth curve of the Muslims on a logarithmic scale. Stations are evenly spaced (so the dense early
/// years stay readable); tap anywhere to jump to the nearest station.
class JourneyChart extends StatelessWidget {
  final List<JourneyEvent> events;
  final int index;
  final ValueChanged<int> onSelect;
  final double height;

  const JourneyChart({
    super.key,
    required this.events,
    required this.index,
    required this.onSelect,
    this.height = 170,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth;
        final painter = _ChartPainter(
          events: events,
          index: index,
          rtl: rtl,
          line: cs.primary,
          text: cs.onSurfaceVariant,
          grid: cs.outlineVariant,
        );
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTapDown: (d) => onSelect(painter.nearest(d.localPosition.dx, w)),
          onHorizontalDragUpdate: (d) => onSelect(painter.nearest(d.localPosition.dx, w)),
          child: CustomPaint(size: Size(w, height), painter: painter),
        );
      },
    );
  }
}

class _ChartPainter extends CustomPainter {
  final List<JourneyEvent> events;
  final int index;
  final bool rtl;
  final Color line;
  final Color text;
  final Color grid;

  _ChartPainter({
    required this.events,
    required this.index,
    required this.rtl,
    required this.line,
    required this.text,
    required this.grid,
  });

  static const _top = 10.0;
  static const _bottom = 22.0;
  static const _logMax = 9.4; // a little above 2 billion

  double get _padL => rtl ? 8 : 40;
  double get _padR => rtl ? 40 : 8;

  double _x(int i, double w) {
    final n = events.length - 1;
    final u = n <= 0 ? 0.0 : i / n;
    final plot = w - _padL - _padR;
    return _padL + (rtl ? 1 - u : u) * plot;
  }

  double _y(double v, double h) {
    final plot = h - _top - _bottom;
    final l = math.log(math.max(v, 1)) / math.ln10;
    return _top + (1 - (l / _logMax).clamp(0.0, 1.0)) * plot;
  }

  int nearest(double dx, double w) {
    var best = 0;
    var bd = double.infinity;
    for (var i = 0; i < events.length; i++) {
      final d = (dx - _x(i, w)).abs();
      if (d < bd) {
        bd = d;
        best = i;
      }
    }
    return best;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width, h = size.height;

    // era bands
    var start = 0;
    for (var i = 1; i <= events.length; i++) {
      if (i == events.length || events[i].era != events[start].era) {
        final x0 = (_x(start, w) + (start > 0 ? _x(start - 1, w) : _x(start, w))) / 2;
        final x1 = (_x(i - 1, w) + (i < events.length ? _x(i, w) : _x(i - 1, w))) / 2;
        final r = Rect.fromLTRB(math.min(x0, x1), _top, math.max(x0, x1), h - _bottom);
        canvas.drawRect(r, Paint()..color = journeyEraColor(events[start].era).withValues(alpha: 0.1));
        start = i;
      }
    }

    // grid + y labels: 1, 1K, 1M, 1B
    final marks = {0.0: '1', 3.0: '1K', 6.0: '1M', 9.0: '1B'};
    marks.forEach((l, s) {
      final y = _top + (1 - l / _logMax) * (h - _top - _bottom);
      canvas.drawLine(Offset(_padL, y), Offset(w - _padR, y), Paint()..color = grid.withValues(alpha: 0.5)..strokeWidth = 0.8);
      final tp = TextPainter(
        text: TextSpan(text: s, style: TextStyle(fontSize: 10, color: text)),
        textDirection: TextDirection.ltr,
      )..layout();
      final x = rtl ? w - _padR + 6 : _padL - 6 - tp.width;
      tp.paint(canvas, Offset(x, y - tp.height / 2));
    });

    // running maximum so reported numbers of a single event never make the curve go down
    final vals = <double>[];
    var run = 0.0;
    for (final e in events) {
      run = math.max(run, e.count);
      vals.add(run);
    }

    final pts = [for (var i = 0; i < events.length; i++) Offset(_x(i, w), _y(vals[i], h))];

    // area under the curve
    final area = Path()..moveTo(pts.first.dx, h - _bottom);
    for (final p in pts) {
      area.lineTo(p.dx, p.dy);
    }
    area.lineTo(pts.last.dx, h - _bottom);
    area.close();
    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [line.withValues(alpha: 0.28), line.withValues(alpha: 0.02)],
        ).createShader(Rect.fromLTWH(0, _top, w, h)),
    );

    // dim line (future) then bright line (up to the current station)
    final all = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (final p in pts.skip(1)) {
      all.lineTo(p.dx, p.dy);
    }
    canvas.drawPath(all, Paint()..color = line.withValues(alpha: 0.3)..style = PaintingStyle.stroke..strokeWidth = 2);
    final done = Path()..moveTo(pts.first.dx, pts.first.dy);
    for (var i = 1; i <= index && i < pts.length; i++) {
      done.lineTo(pts[i].dx, pts[i].dy);
    }
    canvas.drawPath(done, Paint()..color = line..style = PaintingStyle.stroke..strokeWidth = 2.8..strokeCap = StrokeCap.round..strokeJoin = StrokeJoin.round);

    // station dots
    for (var i = 0; i < pts.length; i++) {
      final col = journeyEraColor(events[i].era);
      canvas.drawCircle(pts[i], i <= index ? 2.6 : 2, Paint()..color = col.withValues(alpha: i <= index ? 1 : 0.5));
    }

    // current station
    final cur = pts[index.clamp(0, pts.length - 1)];
    canvas.drawLine(Offset(cur.dx, _top), Offset(cur.dx, h - _bottom), Paint()..color = line.withValues(alpha: 0.5)..strokeWidth = 1);
    canvas.drawCircle(cur, 11, Paint()..color = line.withValues(alpha: 0.18));
    canvas.drawCircle(cur, 6, Paint()..color = Colors.white);
    canvas.drawCircle(cur, 4.2, Paint()..color = journeyEraColor(events[index.clamp(0, events.length - 1)].era));

    // x labels: first and last years
    final a = TextPainter(
      text: TextSpan(text: '${events.first.year}', style: TextStyle(fontSize: 10, color: text)),
      textDirection: TextDirection.ltr,
    )..layout();
    final b = TextPainter(
      text: TextSpan(text: '${events.last.year}', style: TextStyle(fontSize: 10, color: text)),
      textDirection: TextDirection.ltr,
    )..layout();
    final ax = _x(0, w) - (rtl ? a.width : 0);
    final bx = _x(events.length - 1, w) - (rtl ? 0 : b.width);
    a.paint(canvas, Offset(ax.clamp(0.0, w - a.width), h - 15));
    b.paint(canvas, Offset(bx.clamp(0.0, w - b.width), h - 15));
  }

  @override
  bool shouldRepaint(_ChartPainter old) => old.index != index || old.rtl != rtl || old.line != line || old.events != events;
}
