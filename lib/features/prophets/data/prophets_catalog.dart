import 'prophets_i18n.dart';

class ProphetEntry {
  final String id;
  final Tr name;
  final bool ready;
  const ProphetEntry(this.id, this.name, this.ready);
}

/// Only Noah is open for now; all the rest are locked until their stories ship.
class ProphetsCatalog {
  ProphetsCatalog._();

  static const List<ProphetEntry> all = [
    ProphetEntry('noah', {'ar': 'نوح', 'en': 'Noah'}, true),
    ProphetEntry('adam', {'ar': 'آدم', 'en': 'Adam'}, false),
    ProphetEntry('idris', {'ar': 'إدريس', 'en': 'Idris'}, false),
    ProphetEntry('hud', {'ar': 'هود', 'en': 'Hud'}, false),
    ProphetEntry('salih', {'ar': 'صالح', 'en': 'Salih'}, false),
    ProphetEntry('ibrahim', {'ar': 'إبراهيم', 'en': 'Ibrahim'}, false),
    ProphetEntry('lut', {'ar': 'لوط', 'en': 'Lut'}, false),
    ProphetEntry('ismail', {'ar': 'إسماعيل', 'en': 'Ismail'}, false),
    ProphetEntry('ishaq', {'ar': 'إسحاق', 'en': 'Ishaq'}, false),
    ProphetEntry('yaqub', {'ar': 'يعقوب', 'en': 'Yaqub'}, false),
    ProphetEntry('yusuf', {'ar': 'يوسف', 'en': 'Yusuf'}, false),
    ProphetEntry('ayyub', {'ar': 'أيوب', 'en': 'Ayyub'}, false),
    ProphetEntry('shuayb', {'ar': 'شعيب', 'en': 'Shuayb'}, false),
    ProphetEntry('musa', {'ar': 'موسى', 'en': 'Musa'}, false),
    ProphetEntry('harun', {'ar': 'هارون', 'en': 'Harun'}, false),
    ProphetEntry('dhulkifl', {'ar': 'ذو الكفل', 'en': 'Dhul-Kifl'}, false),
    ProphetEntry('dawud', {'ar': 'داود', 'en': 'Dawud'}, false),
    ProphetEntry('sulayman', {'ar': 'سليمان', 'en': 'Sulayman'}, false),
    ProphetEntry('ilyas', {'ar': 'إلياس', 'en': 'Ilyas'}, false),
    ProphetEntry('alyasa', {'ar': 'اليسع', 'en': 'Al-Yasa'}, false),
    ProphetEntry('yunus', {'ar': 'يونس', 'en': 'Yunus'}, false),
    ProphetEntry('zakariya', {'ar': 'زكريا', 'en': 'Zakariya'}, false),
    ProphetEntry('yahya', {'ar': 'يحيى', 'en': 'Yahya'}, false),
    ProphetEntry('isa', {'ar': 'عيسى', 'en': 'Isa'}, false),
    ProphetEntry('muhammad', {'ar': 'محمد ﷺ', 'en': 'Muhammad ﷺ'}, false),
  ];
}
