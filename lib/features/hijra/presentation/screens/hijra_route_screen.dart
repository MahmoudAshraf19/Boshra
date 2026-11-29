import 'package:flutter/material.dart';

import '../../engine/station.dart';
import '../../engine/station_registry.dart';
import 'hijra_cave_screen.dart';

class _Stop {
  final String titleAr, titleEn, noteAr, noteEn;
  final String? stationId;
  const _Stop(this.stationId, this.titleAr, this.titleEn, this.noteAr, this.noteEn);
}

/// A schematic map of the Hijrah route: which stations can be walked now.
class HijraRouteScreen extends StatelessWidget {
  const HijraRouteScreen({super.key});

  static const List<_Stop> _stops = <_Stop>[
    _Stop('makkah', 'مكة المكرمة', 'Makkah', 'ليلة الخروج', 'The night of departure'),
    _Stop('thawr', 'غار ثور', 'Cave of Thawr', 'ثلاث ليالٍ', 'Three nights'),
    _Stop('qudayd', 'قُديد وخيمة أم معبد', 'Qudayd & Umm Ma\'bad', 'طريق الساحل', 'The coastal road'),
    _Stop('suraqa', 'سُراقة بن مالك', 'Suraqah ibn Malik', 'الطلب والأمان', 'Pursuit and safety'),
    _Stop('quba', 'قُباء', 'Quba', 'أول مسجد', 'The first mosque'),
    _Stop('madinah', 'المدينة المنورة', 'Madinah', 'نهاية الطريق', 'End of the road'),
  ];

  @override
  Widget build(BuildContext context) {
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    String t(String a, String e) => ar ? a : e;
    return Scaffold(
      backgroundColor: const Color(0xFF0B1020),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        title: Text(t('على درب الهجرة', 'On the road of the Hijrah')),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 4, 18, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(color: const Color(0x22FFFFFF), borderRadius: BorderRadius.circular(14)),
            child: Text(
              t('مخطط توضيحي لنحو ٣٨٠ كم في نحو ٨ أيام — تتفاوت المصادر في المسافات والأيام والمحطات، والمشاهد محاكاة تخيّلية (لا تُصوَّر فيها الذات الشريفة ولا الصحابة).',
                  'A schematic of roughly 380 km over about 8 days — sources differ on distances, days and stops. Scenes are an imaginary simulation (the Prophet ﷺ and the Companions are never depicted).'),
              style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.6),
            ),
          ),
          const SizedBox(height: 18),
          for (var i = 0; i < _stops.length; i++) _row(context, i, ar),
        ],
      ),
    );
  }

  Widget _row(BuildContext context, int i, bool ar) {
    final s = _stops[i];
    final HijraStation? st = HijraStations.byId(s.stationId);
    final last = i == _stops.length - 1;
    final on = st != null;
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          SizedBox(
            width: 30,
            child: Column(
              children: [
                Container(
                  width: 16,
                  height: 16,
                  margin: const EdgeInsets.only(top: 18),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: on ? const Color(0xFFE6C877) : Colors.transparent,
                    border: Border.all(color: on ? const Color(0xFFE6C877) : Colors.white38, width: 2),
                  ),
                ),
                if (!last) Expanded(child: Container(width: 2, color: Colors.white24)),
              ],
            ),
          ),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: Material(
                color: on ? const Color(0x2A2F5D50) : const Color(0x11FFFFFF),
                borderRadius: BorderRadius.circular(16),
                child: InkWell(
                  borderRadius: BorderRadius.circular(16),
                  onTap: on
                      ? () => Navigator.push(context, MaterialPageRoute<void>(builder: (_) => HijraCaveScreen(station: st)))
                      : null,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(ar ? s.titleAr : s.titleEn,
                                  style: TextStyle(color: on ? Colors.white : Colors.white54, fontSize: 16, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 3),
                              Text(on ? (ar ? st.subtitleAr : st.subtitleEn) : (ar ? s.noteAr : s.noteEn),
                                  style: const TextStyle(color: Colors.white54, fontSize: 12.5)),
                            ],
                          ),
                        ),
                        Icon(on ? Icons.play_circle_fill_rounded : Icons.lock_clock_rounded,
                            color: on ? const Color(0xFFE6C877) : Colors.white30),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
