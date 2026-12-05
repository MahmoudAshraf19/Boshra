import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../../../core/season/season_service.dart';
import '../../../core/theme/season_theme.dart';
import '../data/rajab_store.dart';
import 'rajab_screen.dart';
import 'rajab_sky.dart';
import 'rajab_widgets.dart';

/// Home card of the Rajab season. Renders nothing outside Rajab (or when the user switched it off).
class RajabCard extends StatelessWidget {
  const RajabCard({super.key});

  @override
  Widget build(BuildContext context) {
    final season = context.watch<SeasonProvider>();
    if (!season.active) return const SizedBox.shrink();
    return _RajabCardBody(info: season.info);
  }
}

class _RajabCardBody extends StatefulWidget {
  final SeasonInfo info;
  const _RajabCardBody({required this.info});

  @override
  State<_RajabCardBody> createState() => _RajabCardBodyState();
}

class _RajabCardBodyState extends State<_RajabCardBody> {
  final _store = RajabStore.instance;

  @override
  void initState() {
    super.initState();
    _store.load();
  }

  void _open() => Navigator.push(context, MaterialPageRoute(builder: (_) => const RajabScreen()));

  /// While the season is simulated the "today" of the habits is the simulated Rajab day, so the tree reacts.
  DateTime _today(SeasonInfo info) => info.isPreview ? info.dateOfDay(info.hijriDay) : DateTime.now();

  @override
  Widget build(BuildContext context) {
    const p = SeasonPalette.rajab;
    final info = widget.info;
    return AnimatedBuilder(
      animation: _store,
      builder: (context, _) {
        final today = _today(info);
        final growth = _store.growth(info);
        final doneToday = _store.doneCountOn(today);
        final total = _store.habits.length;
        final streak = _store.streak(today);
        return Semantics(
          button: true,
          label: rj(context, 'رحلة رجب إلى رمضان', 'Rajab to Ramadan journey'),
          child: RajabPressable(
            onTap: _open,
            scale: 0.985,
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(28),
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: p.night),
                border: Border.all(color: p.gold.withValues(alpha: 0.28)),
                boxShadow: [BoxShadow(color: p.indigo.withValues(alpha: 0.45), blurRadius: 24, offset: const Offset(0, 10))],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(28),
                child: Stack(
                  children: [
                    const Positioned.fill(child: RajabSky(stars: 26, tint: false, crescentScale: 0.7)),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(18, 16, 18, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              RajabTitle(rj(context, 'رجب', 'Rajab'), size: 38),
                              const SizedBox(width: 10),
                              Flexible(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(rj(context, '${rjN(context, info.hijriYear)} هـ', '${info.hijriYear} AH'),
                                        style: TextStyle(color: p.gold, fontWeight: FontWeight.w800, fontSize: 13)),
                                    Text(
                                      rj(context, 'من الأشهر الحُرم', 'A sacred month'),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                      style: TextStyle(color: p.mist.withValues(alpha: 0.8), fontSize: 12),
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              if (streak > 0) _streakPill(context, streak),
                            ],
                          ),
                          const SizedBox(height: 12),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      rj(context, 'اليوم ${rjN(context, info.hijriDay)} من رجب', 'Day ${info.hijriDay} of Rajab'),
                                      style: TextStyle(color: p.mist, fontSize: 13.5, fontWeight: FontWeight.w600),
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        GoldNumber(rjN(context, info.daysToRamadan), size: 54),
                                        const SizedBox(width: 8),
                                        Flexible(
                                          child: Padding(
                                            padding: const EdgeInsets.only(bottom: 6),
                                            child: Text(
                                              rj(context, 'يوم على\nرمضان', 'days to\nRamadan'),
                                              style: TextStyle(color: p.mist, fontSize: 13, height: 1.25, fontWeight: FontWeight.w600),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(width: 96, height: 92, child: SeasonTree(growth: growth, height: 92)),
                            ],
                          ),
                          const SizedBox(height: 8),
                          RoadToRamadan(info: info, compact: true),
                          const SizedBox(height: 10),
                          if (info.isWhiteDay) _whiteStrip(context, today) else _habitsStrip(context, doneToday, total),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _streakPill(BuildContext context, int streak) {
    const p = SeasonPalette.rajab;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: p.gold.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: p.gold.withValues(alpha: 0.35)),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(Icons.local_fire_department_rounded, size: 16, color: p.gold),
        const SizedBox(width: 4),
        Text(rjN(context, streak), style: TextStyle(color: p.gold, fontWeight: FontWeight.w800, fontSize: 13)),
      ]),
    );
  }

  Widget _habitsStrip(BuildContext context, int done, int total) {
    const p = SeasonPalette.rajab;
    final all = total > 0 && done >= total;
    final text = total == 0
        ? rj(context, 'ازرع شجرتك: اختر ٣ عادات صغيرة', 'Plant your tree: pick 3 small habits')
        : all
            ? rj(context, 'أتممت عادات اليوم، بارك الله فيك', 'Today’s habits are done, well done')
            : rj(context, 'عادات اليوم: ${rjN(context, done)} من ${rjN(context, total)}', 'Today’s habits: $done of $total');
    return _strip(
      context,
      icon: total == 0 ? Icons.eco_rounded : (all ? Icons.verified_rounded : Icons.check_circle_rounded),
      text: text,
      cta: rj(context, total == 0 ? 'ابدأ' : 'افتح', total == 0 ? 'Start' : 'Open'),
      onCta: _open,
      glow: p.teal,
      progress: total == 0 ? null : done / total,
    );
  }

  Widget _whiteStrip(BuildContext context, DateTime today) {
    final fasted = _store.isFasted(today);
    return _strip(
      context,
      icon: Icons.brightness_2_rounded,
      text: fasted
          ? rj(context, 'من الأيام البيض، تقبّل الله صيامك', 'A White Day, may Allah accept your fast')
          : rj(context, 'اليوم من الأيام البيض، هل صمت؟', 'Today is a White Day, are you fasting?'),
      cta: fasted ? rj(context, 'تراجع', 'Undo') : rj(context, 'صمت', 'I fasted'),
      onCta: () {
        HapticFeedback.mediumImpact();
        _store.toggleFasted(today);
      },
      glow: SeasonPalette.rajab.gold,
    );
  }

  Widget _strip(
    BuildContext context, {
    required IconData icon,
    required String text,
    required String cta,
    required VoidCallback onCta,
    required Color glow,
    double? progress,
  }) {
    const p = SeasonPalette.rajab;
    return Container(
      padding: const EdgeInsetsDirectional.fromSTEB(12, 8, 8, 8),
      decoration: BoxDecoration(
        color: glow.withValues(alpha: 0.16),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: glow.withValues(alpha: 0.35)),
      ),
      child: Row(
        children: [
          Icon(icon, size: 18, color: p.gold),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(text, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: p.mist, fontSize: 12.5, fontWeight: FontWeight.w600)),
                if (progress != null) ...[
                  const SizedBox(height: 6),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: progress.clamp(0.0, 1.0),
                      minHeight: 4,
                      backgroundColor: Colors.white.withValues(alpha: 0.12),
                      valueColor: AlwaysStoppedAnimation(p.gold),
                    ),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: onCta,
            behavior: HitTestBehavior.opaque,
            child: Container(
              constraints: const BoxConstraints(minHeight: 40, minWidth: 56),
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              decoration: BoxDecoration(color: p.gold, borderRadius: BorderRadius.circular(13)),
              child: Text(cta, style: TextStyle(color: p.ink, fontWeight: FontWeight.w800, fontSize: 12.5)),
            ),
          ),
        ],
      ),
    );
  }
}
