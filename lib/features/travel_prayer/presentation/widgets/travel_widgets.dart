import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../engine/journey.dart';
import '../../engine/prayer_phase.dart';
import '../../engine/travel_planner.dart';

typedef Tr = String Function(String key, [Map<String, Object> args]);

/// Reads instants on ONE clock (the departure city's or the destination's).
class TripClock {
  final int offsetMin;

  /// Wall-clock date of the departure on this clock (fields only).
  final DateTime refDay;
  final Tr t;

  TripClock({required this.offsetMin, required DateTime departUtc, required this.t})
      : refDay = _day(departUtc.add(Duration(minutes: offsetMin)));

  static DateTime _day(DateTime w) => DateTime.utc(w.year, w.month, w.day);

  DateTime wall(DateTime utc) => utc.toUtc().add(Duration(minutes: offsetMin));

  static String two(int v) => v.toString().padLeft(2, '0');

  /// "14:05"
  String hm(DateTime utc) {
    final w = wall(utc);
    return '${two(w.hour)}:${two(w.minute)}';
  }

  /// "14:05" or "14:05 · next day".
  String hmDay(DateTime utc) {
    final w = wall(utc);
    final d = _day(w).difference(refDay).inDays;
    final base = '${two(w.hour)}:${two(w.minute)}';
    if (d == 0) return base;
    return '$base · ${d > 0 ? t('tomorrow_tag') : t('yesterday_tag')}';
  }

  /// "23/11 14:05"
  String stamp(DateTime utc) {
    final w = wall(utc);
    return '${w.day}/${w.month} ${two(w.hour)}:${two(w.minute)}';
  }
}

String formatDuration(Tr t, Duration d) {
  final total = d.inMinutes < 0 ? 0 : d.inMinutes;
  final h = total ~/ 60, m = total % 60;
  if (h > 0 && m > 0) return t('dur_fmt', {'h': h, 'm': m});
  if (h > 0) return t('hr_fmt', {'h': h});
  return t('min_fmt', {'m': m});
}

Color phaseColor(PrayerPhase p) {
  switch (p) {
    case PrayerPhase.fajr:
      return const Color(0xFF5B8DB8);
    case PrayerPhase.dhuhr:
      return const Color(0xFFE0A526);
    case PrayerPhase.asr:
      return const Color(0xFFD98B58);
    case PrayerPhase.maghrib:
      return const Color(0xFFC25450);
    case PrayerPhase.isha:
      return const Color(0xFF4A5A8F);
    case PrayerPhase.forenoon:
      return const Color(0xFF9AA58A);
    case PrayerPhase.undetermined:
      return const Color(0xFF8A8A8A);
  }
}

Color prayerColor(int prayer) => phaseColor(PrayerPhaseX.ofPrayer(prayer));

/// Rounded card used by every block of the screen.
class TravelCard extends StatelessWidget {
  final Widget child;
  final EdgeInsetsGeometry padding;
  final Color? color;
  final Color? borderColor;

  const TravelCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.color,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: borderColor ?? cs.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: child,
    );
  }
}

class SectionLabel extends StatelessWidget {
  final String text;
  final IconData? icon;
  const SectionLabel(this.text, {super.key, this.icon});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(children: [
        if (icon != null) ...[Icon(icon, size: 19, color: cs.primary), const SizedBox(width: 8)],
        Expanded(child: Text(text, style: const TextStyle(fontSize: 16.5, fontWeight: FontWeight.bold))),
      ]),
    );
  }
}

/// Small rounded label.
class MiniChip extends StatelessWidget {
  final String text;
  final Color color;
  final IconData? icon;
  const MiniChip(this.text, {super.key, required this.color, this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(color: color.withValues(alpha: 0.14), borderRadius: BorderRadius.circular(20)),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        if (icon != null) ...[Icon(icon, size: 14, color: color), const SizedBox(width: 4)],
        Flexible(
          child: Text(text, style: TextStyle(fontSize: 12.5, fontWeight: FontWeight.w600, color: color)),
        ),
      ]),
    );
  }
}

/// Arrow showing where the Qibla is relative to the nose of the aircraft / vehicle.
class QiblaArrow extends StatelessWidget {
  /// Degrees clockwise from straight ahead.
  final double relative;
  final double size;
  const QiblaArrow({super.key, required this.relative, this.size = 58});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      width: size,
      height: size,
      child: Stack(alignment: Alignment.center, children: [
        Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: cs.primary.withValues(alpha: 0.08),
            border: Border.all(color: cs.primary.withValues(alpha: 0.3)),
          ),
        ),
        Positioned(
          top: 3,
          child: Icon(Icons.flight_rounded, size: size * 0.2, color: cs.onSurfaceVariant),
        ),
        Transform.rotate(
          angle: relative * math.pi / 180,
          child: Icon(Icons.navigation_rounded, size: size * 0.52, color: cs.primary),
        ),
      ]),
    );
  }
}

/// Day-strip of the whole trip: every prayer window, take-off, landing and "now".
class PhaseTimeline extends StatelessWidget {
  final TravelPlan plan;
  final TripClock clock;
  final DateTime? nowUtc;
  final Tr t;
  final String Function(int) prayerName;

  const PhaseTimeline({
    super.key,
    required this.plan,
    required this.clock,
    required this.nowUtc,
    required this.t,
    required this.prayerName,
  });

  @override
  Widget build(BuildContext context) {
    final j = plan.journey;
    final from = j.departUtc.subtract(const Duration(minutes: 40));
    final to = j.arriveUtc.add(const Duration(minutes: 40));
    final cs = Theme.of(context).colorScheme;

    final spans = <_Seg>[];
    for (final s in plan.spans) {
      if (!s.endUtc.isAfter(from) || !s.startUtc.isBefore(to)) continue;
      final a = s.startUtc.isBefore(from) ? from : s.startUtc;
      final b = s.endUtc.isAfter(to) ? to : s.endUtc;
      final idx = s.phase.prayerIndex;
      spans.add(_Seg(a, b, phaseColor(s.phase), idx >= 0 ? prayerName(idx) : ''));
    }

    final used = <PrayerPhase>{
      for (final s in plan.spans)
        if (s.endUtc.isAfter(from) && s.startUtc.isBefore(to)) s.phase,
    };

    return Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      Directionality(
        textDirection: TextDirection.ltr,
        child: SizedBox(
          height: 96,
          child: CustomPaint(
            painter: _TimelinePainter(
              from: from,
              to: to,
              segs: spans,
              takeoff: j.airborneStart,
              landing: j.airborneEnd,
              now: nowUtc,
              textColor: cs.onSurface,
              mutedColor: cs.onSurfaceVariant,
              lineColor: cs.outline,
              fmt: clock.hm,
              isFlight: j.kind == JourneyKind.flight,
            ),
          ),
        ),
      ),
      const SizedBox(height: 8),
      Wrap(spacing: 12, runSpacing: 6, children: [
        for (final p in const [
          PrayerPhase.fajr,
          PrayerPhase.dhuhr,
          PrayerPhase.asr,
          PrayerPhase.maghrib,
          PrayerPhase.isha,
        ])
          if (used.contains(p)) _LegendDot(phaseColor(p), prayerName(p.prayerIndex)),
        if (used.contains(PrayerPhase.forenoon)) _LegendDot(phaseColor(PrayerPhase.forenoon), t('no_prayer_zone')),
        if (used.contains(PrayerPhase.undetermined)) _LegendDot(phaseColor(PrayerPhase.undetermined), t('undetermined_zone')),
      ]),
    ]);
  }
}

class _LegendDot extends StatelessWidget {
  final Color color;
  final String label;
  const _LegendDot(this.color, this.label);

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 11, height: 11, decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3))),
      const SizedBox(width: 5),
      Text(label, style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant)),
    ]);
  }
}

class _Seg {
  final DateTime a;
  final DateTime b;
  final Color color;
  final String label;
  _Seg(this.a, this.b, this.color, this.label);
}

class _TimelinePainter extends CustomPainter {
  final DateTime from;
  final DateTime to;
  final List<_Seg> segs;
  final DateTime takeoff;
  final DateTime landing;
  final DateTime? now;
  final Color textColor;
  final Color mutedColor;
  final Color lineColor;
  final String Function(DateTime) fmt;
  final bool isFlight;

  _TimelinePainter({
    required this.from,
    required this.to,
    required this.segs,
    required this.takeoff,
    required this.landing,
    required this.now,
    required this.textColor,
    required this.mutedColor,
    required this.lineColor,
    required this.fmt,
    required this.isFlight,
  });

  double _x(DateTime t, double w) {
    final total = to.difference(from).inSeconds;
    if (total <= 0) return 0;
    return (t.difference(from).inSeconds / total).clamp(0.0, 1.0) * w;
  }

  void _text(Canvas c, String s, Offset o, {Color? color, double size = 11, FontWeight? weight, bool center = false, double? maxW}) {
    final tp = TextPainter(
      text: TextSpan(text: s, style: TextStyle(color: color ?? textColor, fontSize: size, fontWeight: weight)),
      textDirection: TextDirection.ltr,
      maxLines: 1,
      ellipsis: '…',
    )..layout(maxWidth: maxW ?? double.infinity);
    c.save();
    c.translate(center ? o.dx - tp.width / 2 : o.dx, o.dy);
    tp.paint(c, Offset.zero);
    c.restore();
  }

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    const barTop = 34.0, barH = 32.0;
    final rrect = RRect.fromRectAndRadius(Rect.fromLTWH(0, barTop, w, barH), const Radius.circular(10));
    canvas.save();
    canvas.clipRRect(rrect);
    for (final s in segs) {
      final x0 = _x(s.a, w), x1 = _x(s.b, w);
      canvas.drawRect(Rect.fromLTRB(x0, barTop, x1, barTop + barH), Paint()..color = s.color);
      if (x1 - x0 > 46 && s.label.isNotEmpty) {
        _text(canvas, s.label, Offset((x0 + x1) / 2, barTop + 9), color: Colors.white, size: 11.5, weight: FontWeight.w700, center: true, maxW: x1 - x0 - 6);
      }
    }
    // shade the parts of the bar that are NOT part of the trip
    final shade = Paint()..color = Colors.black.withValues(alpha: 0.28);
    canvas.drawRect(Rect.fromLTRB(0, barTop, _x(takeoff, w), barTop + barH), shade);
    canvas.drawRect(Rect.fromLTRB(_x(landing, w), barTop, w, barTop + barH), shade);
    canvas.restore();

    // airborne bracket above the bar
    final tx = _x(takeoff, w), lx = _x(landing, w);
    final line = Paint()
      ..color = lineColor
      ..strokeWidth = 1.6
      ..style = PaintingStyle.stroke;
    canvas.drawLine(Offset(tx, 22), Offset(lx, 22), line);
    canvas.drawLine(Offset(tx, 22), Offset(tx, barTop), line);
    canvas.drawLine(Offset(lx, 22), Offset(lx, barTop), line);
    _text(canvas, isFlight ? '✈' : '➜', Offset((tx + lx) / 2, 4), size: 14, color: mutedColor, center: true);

    // times under the bar
    final startTxt = fmt(takeoff), endTxt = fmt(landing);
    _text(canvas, startTxt, Offset(tx.clamp(18.0, w - 18.0), barTop + barH + 6), size: 11.5, weight: FontWeight.w700, center: true);
    final endX = lx.clamp(18.0, w - 18.0);
    if ((endX - tx.clamp(18.0, w - 18.0)).abs() > 44) {
      _text(canvas, endTxt, Offset(endX, barTop + barH + 6), size: 11.5, weight: FontWeight.w700, center: true);
    }

    // "now"
    final n = now;
    if (n != null && n.isAfter(from) && n.isBefore(to)) {
      final nx = _x(n, w);
      final p = Paint()..color = Colors.redAccent..strokeWidth = 2.2;
      canvas.drawLine(Offset(nx, 14), Offset(nx, barTop + barH + 2), p);
      canvas.drawCircle(Offset(nx, 14), 4.5, Paint()..color = Colors.redAccent);
    }
  }

  @override
  bool shouldRepaint(covariant _TimelinePainter o) =>
      o.from != from || o.to != to || o.now != now || o.segs != segs || o.textColor != textColor;
}

/// One prayer window that touches the trip.
class PrayerEntryCard extends StatelessWidget {
  final PrayerEntry entry;
  final TravelPlan plan;
  final TripClock clock;
  final Tr t;
  final String Function(int) prayerName;

  const PrayerEntryCard({
    super.key,
    required this.entry,
    required this.plan,
    required this.clock,
    required this.t,
    required this.prayerName,
  });

  String _advice() {
    final e = entry;
    if (e.opensAt == OpensAt.afterLanding) return t('adv_after');
    final left = formatDuration(t, e.leftAfterLanding);
    if (!e.mustPrayBeforeLanding) {
      if (e.opensAt == OpensAt.beforeDeparture) return t('adv_open_all');
      return t('adv_trip_flex', {'t': left});
    }
    return e.opensAt == OpensAt.beforeDeparture ? t('adv_before_must') : t('adv_trip_must');
  }

  String _opens() {
    final e = entry;
    switch (e.opensAt) {
      case OpensAt.beforeDeparture:
        return t('opens_before', {'t': formatDuration(t, e.openBeforeDeparture)});
      case OpensAt.inFlight:
        return t('opens_trip', {'t': formatDuration(t, e.startUtc.difference(plan.journey.departUtc))});
      case OpensAt.afterLanding:
        return t('opens_after');
    }
  }

  String _qibla() {
    final r = entry.qiblaRelative!;
    final deg = r.abs().round();
    if (deg <= 8) return t('qibla_ahead');
    if (deg >= 172) return t('qibla_behind');
    return r > 0 ? t('qibla_right', {'deg': deg}) : t('qibla_left', {'deg': deg});
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final e = entry;
    final color = prayerColor(e.prayer);
    final rak = e.prayer == 3 ? t('rak3') : (e.prayer == 0 ? t('rak2') : t('rak4'));
    final startTxt = (e.startKnown ? '' : '… ') + clock.hmDay(e.startUtc);
    final endTxt = clock.hmDay(e.endUtc) + (e.endKnown ? '' : ' …');
    final shortFrom = e.shortenable && e.travelerFromUtc != null && e.travelerFromUtc!.isAfter(e.startUtc);

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: cs.surfaceContainerLow,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: cs.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: IntrinsicHeight(
          child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            Container(width: 6, color: color),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Text(prayerName(e.prayer), style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                    const Spacer(),
                    MiniChip(rak, color: cs.onSurfaceVariant),
                    if (e.shortenable) ...[
                      const SizedBox(width: 6),
                      MiniChip(t('qasr_badge'), color: cs.primary, icon: Icons.compress_rounded),
                    ],
                  ]),
                  const SizedBox(height: 10),
                  Row(children: [
                    Icon(Icons.schedule_rounded, size: 17, color: color),
                    const SizedBox(width: 6),
                    Text('${t('window')}: ', style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13.5)),
                    Flexible(
                      child: Directionality(
                        textDirection: TextDirection.ltr,
                        child: Text('$startTxt  →  $endTxt',
                            style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5)),
                      ),
                    ),
                  ]),
                  const SizedBox(height: 6),
                  Text(_opens(), style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13, height: 1.4)),
                  const SizedBox(height: 8),
                  Text(_advice(), style: const TextStyle(fontSize: 14, height: 1.45, fontWeight: FontWeight.w600)),
                  if (shortFrom) ...[
                    const SizedBox(height: 6),
                    Text(t('qasr_from', {'t': clock.hmDay(e.travelerFromUtc!)}),
                        style: TextStyle(color: cs.primary, fontSize: 13, height: 1.4)),
                  ],
                  if (e.qiblaRelative != null) ...[
                    const SizedBox(height: 12),
                    Row(children: [
                      QiblaArrow(relative: e.qiblaRelative!),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                          Text(t('qibla_here'), style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5)),
                          const SizedBox(height: 2),
                          Text(_qibla(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14, height: 1.35)),
                          const SizedBox(height: 2),
                          Text(
                            t('kaaba_dist', {'km': t('km_fmt', {'n': e.kaabaKm!.round()})}),
                            style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5),
                          ),
                        ]),
                      ),
                    ]),
                  ],
                  if (e.highLatitude && (e.prayer == 0 || e.prayer == 4)) ...[
                    const SizedBox(height: 8),
                    Text(t('high_lat_note'), style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12, height: 1.4)),
                  ],
                ]),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Dhuhr + Asr / Maghrib + Isha: what combining looks like on this trip.
class PairPlanCard extends StatelessWidget {
  final PairPlan pair;
  final TripClock clock;
  final Tr t;
  final String Function(int) prayerName;

  const PairPlanCard({
    super.key,
    required this.pair,
    required this.clock,
    required this.t,
    required this.prayerName,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final a = prayerName(pair.firstPrayer), b = prayerName(pair.firstPrayer + 1);
    String body;
    switch (pair.reason) {
      case JamReason.hanafi:
        body = t('jam_hanafi');
        break;
      case JamReason.distance:
        body = t('jam_distance');
        break;
      case JamReason.notTraveling:
      case JamReason.ok:
        switch (pair.recommended) {
          case JamChoice.separate:
            body = t('jam_rec_sep');
            break;
          case JamChoice.taqdim:
            body = t('jam_rec_taqdim', {
              'a': a,
              'b': b,
              't1': clock.hmDay(pair.taqdimFrom!),
              't2': clock.hmDay(pair.taqdimTo!),
            });
            break;
          case JamChoice.takhir:
            body = t('jam_rec_takhir', {
              'a': a,
              'b': b,
              't1': clock.hmDay(pair.takhirFrom!),
              't2': clock.hmDay(pair.takhirTo!),
            });
            break;
        }
        break;
    }
    return TravelCard(
      color: cs.primaryContainer.withValues(alpha: 0.35),
      borderColor: cs.primary.withValues(alpha: 0.25),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Icon(Icons.link_rounded, color: cs.primary, size: 20),
          const SizedBox(width: 8),
          Expanded(
            child: Text('${t('jam_title')}: $a + $b',
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15.5)),
          ),
        ]),
        const SizedBox(height: 8),
        Text(body, style: const TextStyle(fontSize: 14, height: 1.5)),
        if (pair.eligible && (pair.taqdimFrom != null || pair.takhirFrom != null)) ...[
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 8, children: [
            if (pair.taqdimFrom != null)
              MiniChip(
                '${t('jam_opt_taqdim')} · ${t('jam_between', {'t1': clock.hm(pair.taqdimFrom!), 't2': clock.hm(pair.taqdimTo!)})}',
                color: cs.primary,
                icon: Icons.fast_forward_rounded,
              ),
            if (pair.takhirFrom != null)
              MiniChip(
                '${t('jam_opt_takhir')} · ${t('jam_between', {'t1': clock.hm(pair.takhirFrom!), 't2': clock.hm(pair.takhirTo!)})}',
                color: cs.tertiary,
                icon: Icons.fast_rewind_rounded,
              ),
          ]),
        ],
      ]),
    );
  }
}
