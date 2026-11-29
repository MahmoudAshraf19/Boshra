import 'package:flutter/material.dart';

/// Number formatting for the tasbih: Arabic-Indic digits + Arabic thousands separator when [ar].
String tsbNum(int n, bool ar) {
  final neg = n < 0;
  final s = n.abs().toString();
  final b = StringBuffer();
  for (var i = 0; i < s.length; i++) {
    if (i > 0 && (s.length - i) % 3 == 0) b.write(ar ? '٬' : ',');
    b.write(s[i]);
  }
  var out = b.toString();
  if (ar) {
    const d = '٠١٢٣٤٥٦٧٨٩';
    out = out.replaceAllMapped(RegExp(r'\d'), (m) => d[int.parse(m[0]!)]);
  }
  return neg ? '-$out' : out;
}

/// One dhikr the user can count.
class TsbDhikr {
  final String id;
  final String ar; // the words
  final String en; // meaning
  final String fadlAr; // a line about its virtue (hadith meaning)
  final String fadlEn;
  final String srcAr; // who reported it
  final String srcEn;
  final int target; // suggested round size (0 = open)
  final bool custom;

  const TsbDhikr({
    required this.id,
    required this.ar,
    required this.en,
    this.fadlAr = '',
    this.fadlEn = '',
    this.srcAr = '',
    this.srcEn = '',
    this.target = 33,
    this.custom = false,
  });

  String text(bool arabic) => arabic ? ar : en;
}

/// The built-in adhkar. Virtues are the *meaning* of authentic hadiths, with their source.
const List<TsbDhikr> kTsbDhikr = [
  TsbDhikr(
    id: 'subhan',
    ar: 'سُبْحَانَ اللّٰه',
    en: 'Glory be to Allah',
    fadlAr: 'التسبيح والتحميد تملآن ما بين السماوات والأرض',
    fadlEn: 'Tasbih and Tahmid fill what is between the heavens and the earth',
    srcAr: 'رواه مسلم',
    srcEn: 'Muslim',
    target: 33,
  ),
  TsbDhikr(
    id: 'hamd',
    ar: 'الْحَمْدُ لِلّٰه',
    en: 'All praise is for Allah',
    fadlAr: 'والحمد لله تملأ الميزان',
    fadlEn: '“Alhamdulillah fills the scale”',
    srcAr: 'رواه مسلم',
    srcEn: 'Muslim',
    target: 33,
  ),
  TsbDhikr(
    id: 'akbar',
    ar: 'اللّٰهُ أَكْبَر',
    en: 'Allah is the Greatest',
    fadlAr: 'التسبيح والتحميد والتكبير دبر كل صلاة تُغفر به الخطايا وإن كانت مثل زبد البحر',
    fadlEn: 'Tasbih, Tahmid and Takbir after each prayer — sins forgiven even if like the foam of the sea',
    srcAr: 'رواه مسلم',
    srcEn: 'Muslim',
    target: 33,
  ),
  TsbDhikr(
    id: 'tahlil',
    ar: 'لَا إِلٰهَ إِلَّا اللّٰه',
    en: 'There is no god but Allah',
    fadlAr: 'أفضل الذكر لا إله إلا الله',
    fadlEn: '“The best dhikr is La ilaha illallah”',
    srcAr: 'رواه الترمذي وحسّنه',
    srcEn: 'Tirmidhi (hasan)',
    target: 100,
  ),
  TsbDhikr(
    id: 'istighfar',
    ar: 'أَسْتَغْفِرُ اللّٰهَ وَأَتُوبُ إِلَيْه',
    en: 'I seek Allah’s forgiveness and repent to Him',
    fadlAr: 'كان ﷺ يستغفر ويتوب إلى الله في اليوم أكثر من سبعين مرة',
    fadlEn: 'The Prophet ﷺ sought forgiveness more than seventy times a day',
    srcAr: 'رواه البخاري',
    srcEn: 'Bukhari',
    target: 100,
  ),
  TsbDhikr(
    id: 'hawqala',
    ar: 'لَا حَوْلَ وَلَا قُوَّةَ إِلَّا بِاللّٰه',
    en: 'There is no might nor power except with Allah',
    fadlAr: 'كنز من كنوز الجنة',
    fadlEn: '“A treasure from the treasures of Paradise”',
    srcAr: 'متفق عليه',
    srcEn: 'Bukhari & Muslim',
    target: 100,
  ),
  TsbDhikr(
    id: 'bihamdih',
    ar: 'سُبْحَانَ اللّٰهِ وَبِحَمْدِه',
    en: 'Glory and praise be to Allah',
    fadlAr: 'من قالها في يوم مئة مرة حُطّت خطاياه وإن كانت مثل زبد البحر',
    fadlEn: 'Whoever says it 100 times a day, his sins are wiped away even if like the foam of the sea',
    srcAr: 'متفق عليه',
    srcEn: 'Bukhari & Muslim',
    target: 100,
  ),
  TsbDhikr(
    id: 'azim',
    ar: 'سُبْحَانَ اللّٰهِ وَبِحَمْدِهِ، سُبْحَانَ اللّٰهِ الْعَظِيم',
    en: 'Glory and praise be to Allah, glory be to Allah the Magnificent',
    fadlAr: 'كلمتان خفيفتان على اللسان، ثقيلتان في الميزان، حبيبتان إلى الرحمن',
    fadlEn: 'Two words light on the tongue, heavy on the scale, beloved to the Most Merciful',
    srcAr: 'متفق عليه',
    srcEn: 'Bukhari & Muslim',
    target: 100,
  ),
  TsbDhikr(
    id: 'salawat',
    ar: 'اللّٰهُمَّ صَلِّ وَسَلِّمْ عَلَى نَبِيِّنَا مُحَمَّد',
    en: 'O Allah, send prayers and peace upon our Prophet Muhammad',
    fadlAr: 'من صلّى عليّ صلاةً صلّى الله عليه بها عشرًا',
    fadlEn: 'Whoever sends one prayer upon me, Allah sends ten upon him',
    srcAr: 'رواه مسلم',
    srcEn: 'Muslim',
    target: 100,
  ),
  TsbDhikr(
    id: 'tawhid',
    ar: 'لَا إِلٰهَ إِلَّا اللّٰهُ وَحْدَهُ لَا شَرِيكَ لَه، لَهُ الْمُلْكُ وَلَهُ الْحَمْدُ وَهُوَ عَلَىٰ كُلِّ شَيْءٍ قَدِير',
    en: 'None has the right to be worshipped but Allah alone, with no partner; His is the dominion and the praise, and He has power over all things',
    fadlAr: 'من قالها في يوم مئة مرة كانت له عدل عشر رقاب وكُتبت له مئة حسنة ومُحيت عنه مئة سيئة',
    fadlEn: 'Said 100 times a day: the reward of freeing ten slaves, 100 good deeds written and 100 sins erased',
    srcAr: 'متفق عليه',
    srcEn: 'Bukhari & Muslim',
    target: 100,
  ),
];

/// "After the prayer" sequence: tasbih ×33, tahmid ×33, takbir ×34 (Muslim).
const List<String> kTsbSeqIds = ['subhan', 'hamd', 'akbar'];
const List<int> kTsbSeqTargets = [33, 33, 34];

/// Round sizes offered in the target sheet (0 = open / no target).
const List<int> kTsbTargets = [33, 99, 100, 500, 1000, 0];

/// Daily goals offered in settings.
const List<int> kTsbGoals = [100, 300, 500, 1000, 3000];

/// Lifetime milestones, in order.
const List<int> kTsbMilestones = [100, 1000, 10000, 100000, 1000000];


/// A bead material: colors for the beads, the string and the screen behind them.
///
/// A material is either free, opened by the lifetime count ([unlockAt]), or the *reward* of a
/// badge ([badge] = the badge id in [kTsbBadges]) — i.e. it opens when that goal is broken.
class TsbTheme {
  final String id;
  final String ar;
  final String en;
  final int unlockAt; // lifetime count needed (only when [badge] is null)
  final String? badge; // the badge that unlocks it
  final Color base;
  final Color light;
  final Color dark;
  final Color glow;
  final Color string;
  final Color bg1;
  final Color bg2;
  final Color ink;

  const TsbTheme({
    required this.id,
    required this.ar,
    required this.en,
    this.unlockAt = 0,
    this.badge,
    required this.base,
    required this.light,
    required this.dark,
    required this.glow,
    required this.string,
    required this.bg1,
    required this.bg2,
    required this.ink,
  });

  String name(bool arabic) => arabic ? ar : en;
}

/// Ordered roughly from the easiest reward to the hardest.
const List<TsbTheme> kTsbThemes = [
  // ---- free
  TsbTheme(
    id: 'oud', ar: 'عُود', en: 'Oud wood',
    base: Color(0xFF8B5A2B), light: Color(0xFFE0A869), dark: Color(0xFF3A210F),
    glow: Color(0xFFFFC46B), string: Color(0xFFB88A55),
    bg1: Color(0xFF2B1C11), bg2: Color(0xFF120A05), ink: Color(0xFFF6E7CF),
  ),
  TsbTheme(
    id: 'pearl', ar: 'لؤلؤ', en: 'Pearl',
    base: Color(0xFFEDE6D6), light: Color(0xFFFFFFFF), dark: Color(0xFF9A917D),
    glow: Color(0xFFFFF0B0), string: Color(0xFFC9C2B0),
    bg1: Color(0xFF1C2B30), bg2: Color(0xFF0B1316), ink: Color(0xFFF2F7F5),
  ),
  // ---- opened by breaking a goal
  TsbTheme(
    id: 'carnelian', ar: 'عقيق', en: 'Carnelian', badge: 'goal1',
    base: Color(0xFFC2461E), light: Color(0xFFFFB08A), dark: Color(0xFF4A1405),
    glow: Color(0xFFFF8A5C), string: Color(0xFFD9A066),
    bg1: Color(0xFF2E150C), bg2: Color(0xFF140703), ink: Color(0xFFFFEDE2),
  ),
  TsbTheme(
    id: 'turquoise', ar: 'فيروز', en: 'Turquoise', badge: 'streak3',
    base: Color(0xFF18A7B5), light: Color(0xFF9CF3F7), dark: Color(0xFF063A44),
    glow: Color(0xFF5EEAF2), string: Color(0xFFC9D6D0),
    bg1: Color(0xFF0B2B33), bg2: Color(0xFF040F13), ink: Color(0xFFE3FDFF),
  ),
  TsbTheme(
    id: 'jade', ar: 'يَشْم', en: 'Jade', badge: 'streak7',
    base: Color(0xFF7DB88A), light: Color(0xFFD6F5DC), dark: Color(0xFF2A4F34),
    glow: Color(0xFFB5F0C2), string: Color(0xFFD8CFA0),
    bg1: Color(0xFF16261B), bg2: Color(0xFF0A130D), ink: Color(0xFFEFFAF1),
  ),
  TsbTheme(
    id: 'emerald', ar: 'زمرّد', en: 'Emerald', badge: 'k1',
    base: Color(0xFF1F9E6E), light: Color(0xFF86F5C6), dark: Color(0xFF06402B),
    glow: Color(0xFF5CF5B2), string: Color(0xFF3FBF8C),
    bg1: Color(0xFF0E2A22), bg2: Color(0xFF05130E), ink: Color(0xFFE4FFF3),
  ),
  TsbTheme(
    id: 'amethyst', ar: 'جَمَشْت', en: 'Amethyst', badge: 'rounds100',
    base: Color(0xFF8A4FC7), light: Color(0xFFD9B8FF), dark: Color(0xFF2D0F4F),
    glow: Color(0xFFC592FF), string: Color(0xFFE9C46A),
    bg1: Color(0xFF231037), bg2: Color(0xFF0D0518), ink: Color(0xFFF4EAFF),
  ),
  TsbTheme(
    id: 'amber', ar: 'كهرمان', en: 'Amber', badge: 'k3',
    base: Color(0xFFE08A1E), light: Color(0xFFFFDC8A), dark: Color(0xFF6E3404),
    glow: Color(0xFFFFB347), string: Color(0xFFE8A74A),
    bg1: Color(0xFF2E1A08), bg2: Color(0xFF130A03), ink: Color(0xFFFFF3DC),
  ),
  TsbTheme(
    id: 'rose', ar: 'وَرد', en: 'Rose quartz', badge: 'salawat1k',
    base: Color(0xFFD98BA5), light: Color(0xFFFFD9E4), dark: Color(0xFF6B2A3F),
    glow: Color(0xFFFFB3CB), string: Color(0xFFEBC9A0),
    bg1: Color(0xFF2E1520), bg2: Color(0xFF14080E), ink: Color(0xFFFFEFF4),
  ),
  TsbTheme(
    id: 'moonstone', ar: 'حجر القمر', en: 'Moonstone', badge: 'sahar',
    base: Color(0xFFB9C4D6), light: Color(0xFFF4F8FF), dark: Color(0xFF4B566B),
    glow: Color(0xFFCFE0FF), string: Color(0xFFA9B6CC),
    bg1: Color(0xFF141B2B), bg2: Color(0xFF070B14), ink: Color(0xFFF0F5FF),
  ),
  TsbTheme(
    id: 'coral', ar: 'يُسْر', en: 'Black coral', badge: 'k10',
    base: Color(0xFF2C2C36), light: Color(0xFF9A9AB0), dark: Color(0xFF040406),
    glow: Color(0xFFE9C46A), string: Color(0xFFE9C46A),
    bg1: Color(0xFF12121A), bg2: Color(0xFF000000), ink: Color(0xFFF3EEDC),
  ),
  TsbTheme(
    id: 'ruby', ar: 'ياقوت', en: 'Ruby', badge: 'goal30',
    base: Color(0xFFB3122E), light: Color(0xFFFF8FA3), dark: Color(0xFF47000F),
    glow: Color(0xFFFF5C7A), string: Color(0xFFE9C46A),
    bg1: Color(0xFF2B0A12), bg2: Color(0xFF12040A), ink: Color(0xFFFFE9EE),
  ),
  TsbTheme(
    id: 'gold', ar: 'ذهب', en: 'Gold', badge: 'streak30',
    base: Color(0xFFD4A017), light: Color(0xFFFFF0A8), dark: Color(0xFF6B4A00),
    glow: Color(0xFFFFD84D), string: Color(0xFFFFE08A),
    bg1: Color(0xFF2A210A), bg2: Color(0xFF110C03), ink: Color(0xFFFFF8DC),
  ),
  TsbTheme(
    id: 'lapis', ar: 'لازورد', en: 'Lapis lazuli', badge: 'k33',
    base: Color(0xFF2748B8), light: Color(0xFF93AEFF), dark: Color(0xFF0A1450),
    glow: Color(0xFF9DB6FF), string: Color(0xFFE9C46A),
    bg1: Color(0xFF0F1A3D), bg2: Color(0xFF050A20), ink: Color(0xFFEAF0FF),
  ),
  TsbTheme(
    id: 'nur', ar: 'نُور', en: 'Nur (light)', badge: 'm1',
    base: Color(0xFFF3E9C6), light: Color(0xFFFFFFFF), dark: Color(0xFFA68B3E),
    glow: Color(0xFFFFF3B0), string: Color(0xFFFFE08A),
    bg1: Color(0xFF0F2A33), bg2: Color(0xFF04121A), ink: Color(0xFFFFFBEA),
  ),
];

TsbTheme tsbThemeById(String id) {
  for (final t in kTsbThemes) {
    if (t.id == id) return t;
  }
  return kTsbThemes.first;
}

// ======================================================================= badges & rewards

/// What a badge measures.
enum TsbMetric { life, streak, rounds, bestDay, goalDays, salawat, istighfar, night, seqDone, variety }

/// Unit word shown next to a progress number.
String tsbMetricUnit(TsbMetric m, bool ar) {
  switch (m) {
    case TsbMetric.life:
      return ar ? 'تسبيحة' : 'counts';
    case TsbMetric.streak:
      return ar ? 'يومًا متتاليًا' : 'days in a row';
    case TsbMetric.rounds:
      return ar ? 'جولة' : 'rounds';
    case TsbMetric.bestDay:
      return ar ? 'تسبيحة في يوم واحد' : 'counts in one day';
    case TsbMetric.goalDays:
      return ar ? 'هدفًا يوميًا' : 'daily goals';
    case TsbMetric.salawat:
      return ar ? 'صلاة على النبي ﷺ' : 'blessings on the Prophet ﷺ';
    case TsbMetric.istighfar:
      return ar ? 'استغفارة' : 'istighfar';
    case TsbMetric.night:
      return ar ? 'تسبيحة في السَّحَر' : 'counts before dawn';
    case TsbMetric.seqDone:
      return ar ? 'ورد بعد الصلاة' : 'after-prayer sets';
    case TsbMetric.variety:
      return ar ? 'أذكار مختلفة' : 'different adhkar';
  }
}

/// A badge and the gifts it brings: a bead material ([theme]) and/or a title ([titleAr]).
class TsbBadge {
  final String id;
  final IconData icon;
  final String ar;
  final String en;
  final String descAr; // how to earn it
  final String descEn;
  final TsbMetric metric;
  final int target;
  final String? theme; // reward: bead material id
  final String? titleAr; // reward: a title shown on the statistics page
  final String? titleEn;
  final int titleRank; // the highest earned rank is the one displayed

  const TsbBadge({
    required this.id,
    required this.icon,
    required this.ar,
    required this.en,
    required this.descAr,
    required this.descEn,
    required this.metric,
    required this.target,
    this.theme,
    this.titleAr,
    this.titleEn,
    this.titleRank = 0,
  });

  String name(bool arabic) => arabic ? ar : en;
  String desc(bool arabic) => arabic ? descAr : descEn;
  String? title(bool arabic) => arabic ? titleAr : titleEn;
  bool get hasReward => theme != null || titleAr != null;
}

const List<TsbBadge> kTsbBadges = [
  // ---- first steps
  TsbBadge(
    id: 'first100', icon: Icons.auto_awesome_rounded, ar: 'أول مئة', en: 'First 100',
    descAr: 'أتمّ ١٠٠ تسبيحة', descEn: 'Count 100 in total',
    metric: TsbMetric.life, target: 100,
    titleAr: 'ذاكر', titleEn: 'Rememberer', titleRank: 1,
  ),
  TsbBadge(
    id: 'goal1', icon: Icons.flag_rounded, ar: 'أول هدف', en: 'First goal',
    descAr: 'حقّق هدفك اليومي لأول مرة', descEn: 'Reach your daily goal for the first time',
    metric: TsbMetric.goalDays, target: 1, theme: 'carnelian',
  ),
  TsbBadge(
    id: 'streak3', icon: Icons.bolt_rounded, ar: 'ثلاثة أيام', en: '3-day streak',
    descAr: 'سبّح ٣ أيام متتالية', descEn: 'Count 3 days in a row',
    metric: TsbMetric.streak, target: 3, theme: 'turquoise',
  ),
  TsbBadge(
    id: 'streak7', icon: Icons.local_fire_department_rounded, ar: 'أسبوع متواصل', en: '7-day streak',
    descAr: 'سبّح ٧ أيام متتالية', descEn: 'Count 7 days in a row',
    metric: TsbMetric.streak, target: 7, theme: 'jade',
    titleAr: 'مواظب', titleEn: 'Steadfast', titleRank: 3,
  ),
  TsbBadge(
    id: 'goal7', icon: Icons.checklist_rounded, ar: 'سبعة أهداف', en: '7 goals',
    descAr: 'حقّق هدفك اليومي ٧ مرات', descEn: 'Reach your daily goal 7 times',
    metric: TsbMetric.goalDays, target: 7,
    titleAr: 'مُنجِز', titleEn: 'Achiever', titleRank: 2,
  ),
  // ---- counts
  TsbBadge(
    id: 'k1', icon: Icons.workspace_premium_rounded, ar: 'ألف تسبيحة', en: '1,000',
    descAr: 'أتمّ ١٬٠٠٠ تسبيحة', descEn: 'Count 1,000 in total',
    metric: TsbMetric.life, target: 1000, theme: 'emerald',
    titleAr: 'مُسبِّح', titleEn: 'Glorifier', titleRank: 4,
  ),
  TsbBadge(
    id: 'rounds100', icon: Icons.repeat_rounded, ar: 'مئة جولة', en: '100 rounds',
    descAr: 'أكمل ١٠٠ جولة', descEn: 'Complete 100 rounds',
    metric: TsbMetric.rounds, target: 100, theme: 'amethyst',
  ),
  TsbBadge(
    id: 'k3', icon: Icons.military_tech_rounded, ar: 'ثلاثة آلاف', en: '3,000',
    descAr: 'أتمّ ٣٬٠٠٠ تسبيحة', descEn: 'Count 3,000 in total',
    metric: TsbMetric.life, target: 3000, theme: 'amber',
  ),
  // ---- the heart's habits
  TsbBadge(
    id: 'variety', icon: Icons.category_rounded, ar: 'بستان الذكر', en: 'Dhikr garden',
    descAr: 'اذكر ٦ أذكار مختلفة، ٣٣ مرة على الأقل لكل ذكر', descEn: 'Count 6 different adhkar, at least 33 each',
    metric: TsbMetric.variety, target: 6,
    titleAr: 'متنوّع الأذكار', titleEn: 'Many-sided rememberer', titleRank: 5,
  ),
  TsbBadge(
    id: 'seq10', icon: Icons.self_improvement_rounded, ar: 'محافظ على الورد', en: 'After-prayer keeper',
    descAr: 'أتمّ ورد ما بعد الصلاة (٣٣·٣٣·٣٤) ١٠ مرات', descEn: 'Finish the after-prayer set (33·33·34) 10 times',
    metric: TsbMetric.seqDone, target: 10,
    titleAr: 'محافظ على الأذكار', titleEn: 'Keeper of the adhkar', titleRank: 6,
  ),
  TsbBadge(
    id: 'istighfar1k', icon: Icons.healing_rounded, ar: 'ألف استغفار', en: '1,000 istighfar',
    descAr: 'استغفر الله ١٬٠٠٠ مرة', descEn: 'Say istighfar 1,000 times',
    metric: TsbMetric.istighfar, target: 1000,
    titleAr: 'مستغفر', titleEn: 'Seeker of forgiveness', titleRank: 7,
  ),
  TsbBadge(
    id: 'salawat1k', icon: Icons.favorite_rounded, ar: 'محبّ النبي ﷺ', en: 'Lover of the Prophet ﷺ',
    descAr: 'صلِّ على النبي ﷺ ١٬٠٠٠ مرة', descEn: 'Send 1,000 blessings upon the Prophet ﷺ',
    metric: TsbMetric.salawat, target: 1000, theme: 'rose',
    titleAr: 'محبّ النبي ﷺ', titleEn: 'Lover of the Prophet ﷺ', titleRank: 8,
  ),
  TsbBadge(
    id: 'sahar', icon: Icons.bedtime_rounded, ar: 'أهل السَّحَر', en: 'Before dawn',
    descAr: 'سبّح ١٠٠ تسبيحة بين الواحدة والخامسة فجرًا', descEn: 'Count 100 between 1 and 5 a.m.',
    metric: TsbMetric.night, target: 100, theme: 'moonstone',
    titleAr: 'من المستغفرين بالأسحار', titleEn: 'Among those who seek forgiveness at dawn', titleRank: 10,
  ),
  // ---- big days and long roads
  TsbBadge(
    id: 'day1000', icon: Icons.wb_sunny_rounded, ar: 'يوم الألف', en: 'A 1,000 day',
    descAr: 'سبّح ١٬٠٠٠ في يوم واحد', descEn: 'Count 1,000 in a single day',
    metric: TsbMetric.bestDay, target: 1000,
    titleAr: 'مجتهد', titleEn: 'Diligent', titleRank: 9,
  ),
  TsbBadge(
    id: 'k10', icon: Icons.military_tech_rounded, ar: 'عشرة آلاف', en: '10,000',
    descAr: 'أتمّ ١٠٬٠٠٠ تسبيحة', descEn: 'Count 10,000 in total',
    metric: TsbMetric.life, target: 10000, theme: 'coral',
    titleAr: 'من الذاكرين', titleEn: 'Among the rememberers', titleRank: 12,
  ),
  TsbBadge(
    id: 'goal30', icon: Icons.track_changes_rounded, ar: 'ثلاثون هدفًا', en: '30 goals',
    descAr: 'حقّق هدفك اليومي ٣٠ مرة', descEn: 'Reach your daily goal 30 times',
    metric: TsbMetric.goalDays, target: 30, theme: 'ruby',
    titleAr: 'صاحب همّة', titleEn: 'High-spirited', titleRank: 9,
  ),
  TsbBadge(
    id: 'streak30', icon: Icons.whatshot_rounded, ar: 'شهر متواصل', en: '30-day streak',
    descAr: 'سبّح ٣٠ يومًا متتاليًا', descEn: 'Count 30 days in a row',
    metric: TsbMetric.streak, target: 30, theme: 'gold',
    titleAr: 'ثابت على العهد', titleEn: 'True to the habit', titleRank: 11,
  ),
  TsbBadge(
    id: 'k33', icon: Icons.stars_rounded, ar: 'ثلاثة وثلاثون ألفًا', en: '33,333',
    descAr: 'أتمّ ٣٣٬٣٣٣ تسبيحة', descEn: 'Count 33,333 in total',
    metric: TsbMetric.life, target: 33333, theme: 'lapis',
  ),
  TsbBadge(
    id: 'k100', icon: Icons.emoji_events_rounded, ar: 'مئة ألف', en: '100,000',
    descAr: 'أتمّ ١٠٠٬٠٠٠ تسبيحة', descEn: 'Count 100,000 in total',
    metric: TsbMetric.life, target: 100000,
    titleAr: 'من الذاكرين الله كثيرًا', titleEn: 'Among those who remember Allah often', titleRank: 13,
  ),
  TsbBadge(
    id: 'm1', icon: Icons.diamond_rounded, ar: 'مليون', en: '1,000,000',
    descAr: 'أتمّ ١٬٠٠٠٬٠٠٠ تسبيحة', descEn: 'Count 1,000,000 in total',
    metric: TsbMetric.life, target: 1000000, theme: 'nur',
    titleAr: 'سابق بالخيرات', titleEn: 'Foremost in good deeds', titleRank: 14,
  ),
];

TsbBadge? tsbBadgeById(String id) {
  for (final b in kTsbBadges) {
    if (b.id == id) return b;
  }
  return null;
}

/// "Beads: Ruby + title “…”" — what a badge gives, in words.
String tsbRewardText(TsbBadge b, bool ar) {
  final parts = <String>[];
  final th = b.theme;
  if (th != null) {
    final t = tsbThemeById(th);
    parts.add(ar ? 'خامة ${t.ar}' : '${t.en} beads');
  }
  final ti = b.title(ar);
  if (ti != null) parts.add(ar ? 'لقب «$ti»' : 'title “$ti”');
  return parts.join(' + ');
}
