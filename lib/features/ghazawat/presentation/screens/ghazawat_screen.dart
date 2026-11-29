import 'package:flutter/material.dart';

import '../../engine/badr_painter.dart';
import 'badr_battle_screen.dart';
import 'fath_battle_screen.dart';
import 'khandaq_battle_screen.dart';
import 'uhud_battle_screen.dart';

class _Ghazwa {
  final String ar, en, whenAr, whenEn;
  final bool ready;
  const _Ghazwa(this.ar, this.en, this.whenAr, this.whenEn, this.ready);
}

/// Entry point of the (experimental) "Ghazawat Rasul Allah" feature.
class GhazawatScreen extends StatelessWidget {
  const GhazawatScreen({super.key});

  static const List<_Ghazwa> _items = [
    _Ghazwa('غزوة بدر الكبرى', 'The Battle of Badr', '١٧ رمضان ٢هـ', '17 Ramadan, 2 AH', true),
    _Ghazwa('غزوة أُحُد', 'The Battle of Uhud', '٧ شوال ٣هـ', '7 Shawwal, 3 AH', true),
    _Ghazwa('غزوة الأحزاب (الخندق)', 'The Battle of the Trench', 'شوال ٥هـ', 'Shawwal, 5 AH', true),
    _Ghazwa('فتح مكة', 'The Conquest of Makkah', '٢٠ رمضان ٨هـ', '20 Ramadan, 8 AH', true),
    _Ghazwa('غزوة حُنين', 'The Battle of Hunayn', 'شوال ٨هـ', 'Shawwal, 8 AH', false),
  ];

  @override
  Widget build(BuildContext context) {
    final ar = Localizations.localeOf(context).languageCode == 'ar';
    String t(String a, String e) => ar ? a : e;
    return Scaffold(
      backgroundColor: BadrColors.bg0,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: Colors.white,
        title: Text(t('غزوات رسول الله ﷺ', 'Campaigns of the Prophet ﷺ')),
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 6, 18, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: BadrColors.gold.withAlpha(28),
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: BadrColors.gold.withAlpha(90)),
            ),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Icon(Icons.science_outlined, color: BadrColors.gold, size: 20),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    t('ميزة تجريبية: مشاهد متحركة تحاكي الغزوة على الخريطة. هي محاكاة تخيّلية؛ لا تُصوَّر فيها الذات الشريفة ولا الصحابة ولا الملائكة.',
                        'Experimental: animated scenes that re-enact each campaign on its map. An imaginary simulation — the Prophet ﷺ, the Companions and the angels are never depicted.'),
                    style: const TextStyle(color: Colors.white70, fontSize: 13, height: 1.6),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          for (final g in _items) _card(context, g, ar),
        ],
      ),
    );
  }

  Widget _card(BuildContext context, _Ghazwa g, bool ar) {
    final on = g.ready;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: on ? const Color(0xFF141C38) : const Color(0xFF0F1428),
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          borderRadius: BorderRadius.circular(18),
          onTap: on
              ? () => Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => g.en.contains('Uhud')
                          ? const UhudBattleScreen()
                          : g.en.contains('Trench')
                              ? const KhandaqBattleScreen()
                              : g.en.contains('Makkah')
                                  ? const FathBattleScreen()
                                  : const BadrBattleScreen(),
                    ),
                  )
              : null,
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: on ? BadrColors.gold.withAlpha(140) : Colors.white12),
            ),
            child: Row(
              children: [
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: on ? BadrColors.gold.withAlpha(36) : Colors.white10,
                  ),
                  child: Icon(on ? Icons.play_arrow_rounded : Icons.lock_outline_rounded,
                      color: on ? BadrColors.gold : Colors.white38),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ar ? g.ar : g.en,
                          style: TextStyle(color: on ? Colors.white : Colors.white54, fontSize: 17, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 3),
                      Text(ar ? g.whenAr : g.whenEn, style: const TextStyle(color: Colors.white38, fontSize: 12.5)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
                  decoration: BoxDecoration(
                    color: on ? BadrColors.gold.withAlpha(36) : Colors.white10,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    on ? (ar ? 'تجريبي' : 'Experimental') : (ar ? 'قريبًا' : 'Soon'),
                    style: TextStyle(color: on ? BadrColors.gold : Colors.white38, fontSize: 11, fontWeight: FontWeight.w700),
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
