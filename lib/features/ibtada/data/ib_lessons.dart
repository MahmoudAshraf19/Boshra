import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Which animated scene a step shows.
enum IbSceneKind { wudu, prayer, icon, kaaba }

class IbScene {
  final IbSceneKind kind;
  final int index; // wudu step / prayer pose
  final IconData? icon;
  final Color? color;
  const IbScene.wudu(this.index) : kind = IbSceneKind.wudu, icon = null, color = null;
  const IbScene.prayer(this.index) : kind = IbSceneKind.prayer, icon = null, color = null;
  const IbScene.icon(this.icon, this.color) : kind = IbSceneKind.icon, index = 0;
  const IbScene.kaaba() : kind = IbSceneKind.kaaba, index = 0, icon = null, color = null;
}

class IbStep {
  final String titleKey;
  final String textKey;
  final IbScene scene;
  final String? arabic; // phrase / dua shown in Arabic (it is the same in every language)
  final bool times3;
  const IbStep(this.titleKey, this.textKey, this.scene, {this.arabic, this.times3 = false});
}

class IbLesson {
  final String id;
  final String titleKey;
  final String descKey;
  final IconData icon;
  final Color color;
  final List<IbStep> steps;
  const IbLesson(this.id, this.titleKey, this.descKey, this.icon, this.color, this.steps);
}

class IbLessons {
  IbLessons._();

  static const _green = Color(0xFF606C38);
  static const _gold = Color(0xFFDDA15E);
  static const _terra = Color(0xFFBC6C25);
  static const _teal = Color(0xFF2A9D8F);
  static const _blue = Color(0xFF4F7CAC);

  static const all = <IbLesson>[
    IbLesson('pillars', 'l_pillars', 'l_pillars_d', Icons.account_balance_rounded, _gold, [
      IbStep('p1_t', 'p1_x', IbScene.icon(Icons.record_voice_over_rounded, _gold),
          arabic: 'أَشْهَدُ أَنْ لَا إِلَهَ إِلَّا اللهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا رَسُولُ اللهِ'),
      IbStep('l_salah', 'p2_x', IbScene.icon(Icons.self_improvement_rounded, _green)),
      IbStep('p3_t', 'p3_x', IbScene.icon(Icons.volunteer_activism_rounded, _terra)),
      IbStep('l_sawm', 'p4_x', IbScene.icon(Icons.nights_stay_rounded, _blue)),
      IbStep('p5_t', 'p5_x', IbScene.kaaba()),
    ]),
    IbLesson('wudu', 'l_wudu', 'l_wudu_d', Icons.water_drop_rounded, _teal, [
      IbStep('wu1_t', 'wu1_x', IbScene.wudu(0), arabic: 'بِسْمِ اللهِ'),
      IbStep('wu2_t', 'wu2_x', IbScene.wudu(1), times3: true),
      IbStep('wu3_t', 'wu3_x', IbScene.wudu(2), times3: true),
      IbStep('wu4_t', 'wu4_x', IbScene.wudu(3), times3: true),
      IbStep('wu5_t', 'wu5_x', IbScene.wudu(4), times3: true),
      IbStep('wu6_t', 'wu6_x', IbScene.wudu(5), times3: true),
      IbStep('wu7_t', 'wu7_x', IbScene.wudu(6)),
      IbStep('wu8_t', 'wu8_x', IbScene.wudu(7), times3: true),
      IbStep('wu9_t', 'wu9_x', IbScene.wudu(8),
          arabic: 'أَشْهَدُ أَنْ لَا إِلَهَ إِلَّا اللهُ وَحْدَهُ لَا شَرِيكَ لَهُ، وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ'),
    ]),
    IbLesson('salah', 'l_salah', 'l_salah_d', Icons.self_improvement_rounded, _green, [
      IbStep('pr1_t', 'pr1_x', IbScene.prayer(0)),
      IbStep('pr2_t', 'pr2_x', IbScene.prayer(1), arabic: 'اللهُ أَكْبَرُ'),
      IbStep('pr3_t', 'pr3_x', IbScene.prayer(2), arabic: 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ'),
      IbStep('pr4_t', 'pr4_x', IbScene.prayer(3), arabic: 'سُبْحَانَ رَبِّيَ الْعَظِيمِ'),
      IbStep('pr5_t', 'pr5_x', IbScene.prayer(4), arabic: 'سَمِعَ اللهُ لِمَنْ حَمِدَهُ، رَبَّنَا وَلَكَ الْحَمْدُ'),
      IbStep('pr6_t', 'pr6_x', IbScene.prayer(5), arabic: 'سُبْحَانَ رَبِّيَ الْأَعْلَى'),
      IbStep('pr7_t', 'pr7_x', IbScene.prayer(6), arabic: 'رَبِّ اغْفِرْ لِي'),
      IbStep('pr8_t', 'pr8_x', IbScene.prayer(7),
          arabic: 'التَّحِيَّاتُ لِلَّهِ وَالصَّلَوَاتُ وَالطَّيِّبَاتُ، السَّلَامُ عَلَيْكَ أَيُّهَا النَّبِيُّ وَرَحْمَةُ اللهِ وَبَرَكَاتُهُ، السَّلَامُ عَلَيْنَا وَعَلَى عِبَادِ اللهِ الصَّالِحِينَ، أَشْهَدُ أَنْ لَا إِلَهَ إِلَّا اللهُ وَأَشْهَدُ أَنَّ مُحَمَّدًا عَبْدُهُ وَرَسُولُهُ'),
      IbStep('pr9_t', 'pr9_x', IbScene.prayer(8), arabic: 'السَّلَامُ عَلَيْكُمْ وَرَحْمَةُ اللهِ'),
    ]),
    IbLesson('sawm', 'l_sawm', 'l_sawm_d', Icons.nights_stay_rounded, _blue, [
      IbStep('sw1_t', 'sw1_x', IbScene.icon(Icons.favorite_rounded, _terra)),
      IbStep('sw2_t', 'sw2_x', IbScene.icon(Icons.dark_mode_rounded, _blue)),
      IbStep('sw3_t', 'sw3_x', IbScene.icon(Icons.no_food_rounded, _terra)),
      IbStep('sw4_t', 'sw4_x', IbScene.icon(Icons.record_voice_over_rounded, _green)),
      IbStep('sw5_t', 'sw5_x', IbScene.icon(Icons.wb_twilight_rounded, _gold),
          arabic: 'ذَهَبَ الظَّمَأُ وَابْتَلَّتِ الْعُرُوقُ وَثَبَتَ الْأَجْرُ إِنْ شَاءَ اللهُ'),
      IbStep('sw6_t', 'sw6_x', IbScene.icon(Icons.restaurant_rounded, _teal)),
    ]),
    IbLesson('road', 'l_road', 'l_road_d', Icons.directions_walk_rounded, _terra, [
      IbStep('rd1_t', 'rd1_x', IbScene.icon(Icons.waving_hand_rounded, _gold),
          arabic: 'السَّلَامُ عَلَيْكُمْ وَرَحْمَةُ اللهِ وَبَرَكَاتُهُ'),
      IbStep('rd2_t', 'rd2_x', IbScene.icon(Icons.cleaning_services_rounded, _teal)),
      IbStep('rd3_t', 'rd3_x', IbScene.icon(Icons.visibility_off_rounded, _blue)),
      IbStep('rd4_t', 'rd4_x', IbScene.icon(Icons.directions_walk_rounded, _green),
          arabic: 'بِسْمِ اللهِ تَوَكَّلْتُ عَلَى اللهِ، وَلَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللهِ'),
      IbStep('rd5_t', 'rd5_x', IbScene.icon(Icons.volunteer_activism_rounded, _terra)),
    ]),
  ];
}

/// Stars earned per lesson (0–3), stored on the device only.
class IbProgress {
  IbProgress._();
  static const _key = 'ibtada_stars_v1';

  static Future<Map<String, int>> load() async {
    final p = await SharedPreferences.getInstance();
    try {
      return (jsonDecode(p.getString(_key) ?? '{}') as Map).map((k, v) => MapEntry('$k', (v as num).toInt()));
    } catch (_) {
      return {};
    }
  }

  static Future<void> saveBest(String lessonId, int stars) async {
    final m = await load();
    if ((m[lessonId] ?? 0) >= stars) return;
    m[lessonId] = stars;
    final p = await SharedPreferences.getInstance();
    await p.setString(_key, jsonEncode(m));
  }
}
