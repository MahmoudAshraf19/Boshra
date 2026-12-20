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
    ProphetEntry('noah', {'ar': 'نوح', 'en': 'Noah', 'es': 'Noé', 'fa': 'نوح', 'fr': 'Noé', 'hi': 'नूह', 'it': 'Noè', 'ur': 'نوح'}, true),
    ProphetEntry('adam', {'ar': 'آدم', 'en': 'Adam', 'es': 'Adán', 'fa': 'آدم', 'fr': 'Adam', 'hi': 'आदम', 'it': 'Adamo', 'ur': 'آدم'}, false),
    ProphetEntry('idris', {'ar': 'إدريس', 'en': 'Idris', 'es': 'Idris', 'fa': 'ادریس', 'fr': 'Idris', 'hi': 'इदरीस', 'it': 'Idris', 'ur': 'ادریس'}, false),
    ProphetEntry('hud', {'ar': 'هود', 'en': 'Hud', 'es': 'Hud', 'fa': 'هود', 'fr': 'Houd', 'hi': 'हूद', 'it': 'Hud', 'ur': 'ہود'}, false),
    ProphetEntry('salih', {'ar': 'صالح', 'en': 'Salih', 'es': 'Salih', 'fa': 'صالح', 'fr': 'Salih', 'hi': 'सालेह', 'it': 'Salih', 'ur': 'صالح'}, false),
    ProphetEntry('ibrahim', {'ar': 'إبراهيم', 'en': 'Ibrahim', 'es': 'Abraham', 'fa': 'ابراهیم', 'fr': 'Ibrahim', 'hi': 'इब्राहीम', 'it': 'Abramo', 'ur': 'ابراہیم'}, false),
    ProphetEntry('lut', {'ar': 'لوط', 'en': 'Lut', 'es': 'Lot', 'fa': 'لوط', 'fr': 'Loth', 'hi': 'लूत', 'it': 'Lot', 'ur': 'لوط'}, false),
    ProphetEntry('ismail', {'ar': 'إسماعيل', 'en': 'Ismail', 'es': 'Ismael', 'fa': 'اسماعیل', 'fr': 'Ismaël', 'hi': 'इस्माईल', 'it': 'Ismaele', 'ur': 'اسماعیل'}, false),
    ProphetEntry('ishaq', {'ar': 'إسحاق', 'en': 'Ishaq', 'es': 'Isaac', 'fa': 'اسحاق', 'fr': 'Isaac', 'hi': 'इसहाक़', 'it': 'Isacco', 'ur': 'اسحاق'}, false),
    ProphetEntry('yaqub', {'ar': 'يعقوب', 'en': 'Yaqub', 'es': 'Jacob', 'fa': 'یعقوب', 'fr': 'Jacob', 'hi': 'याक़ूब', 'it': 'Giacobbe', 'ur': 'یعقوب'}, false),
    ProphetEntry('yusuf', {'ar': 'يوسف', 'en': 'Yusuf', 'es': 'José', 'fa': 'یوسف', 'fr': 'Youssouf', 'hi': 'यूसुफ़', 'it': 'Giuseppe', 'ur': 'یوسف'}, false),
    ProphetEntry('ayyub', {'ar': 'أيوب', 'en': 'Ayyub', 'es': 'Job', 'fa': 'ایوب', 'fr': 'Job', 'hi': 'अय्यूब', 'it': 'Giobbe', 'ur': 'ایوب'}, false),
    ProphetEntry('shuayb', {'ar': 'شعيب', 'en': 'Shuayb', 'es': 'Shuaib', 'fa': 'شعیب', 'fr': 'Chouaïb', 'hi': 'शुऐब', 'it': 'Shuayb', 'ur': 'شعیب'}, false),
    ProphetEntry('musa', {'ar': 'موسى', 'en': 'Musa', 'es': 'Moisés', 'fa': 'موسی', 'fr': 'Moïse', 'hi': 'मूसा', 'it': 'Mosè', 'ur': 'موسیٰ'}, false),
    ProphetEntry('harun', {'ar': 'هارون', 'en': 'Harun', 'es': 'Aarón', 'fa': 'هارون', 'fr': 'Aaron', 'hi': 'हारून', 'it': 'Aronne', 'ur': 'ہارون'}, false),
    ProphetEntry('dhulkifl', {'ar': 'ذو الكفل', 'en': 'Dhul-Kifl', 'es': 'Dhul-Kifl', 'fa': 'ذوالکفل', 'fr': 'Dhul-Kifl', 'hi': 'ज़ुल-किफ़्ल', 'it': 'Dhul-Kifl', 'ur': 'ذوالکفل'}, false),
    ProphetEntry('dawud', {'ar': 'داود', 'en': 'Dawud', 'es': 'David', 'fa': 'داوود', 'fr': 'David', 'hi': 'दाऊद', 'it': 'Davide', 'ur': 'داؤد'}, false),
    ProphetEntry('sulayman', {'ar': 'سليمان', 'en': 'Sulayman', 'es': 'Salomón', 'fa': 'سلیمان', 'fr': 'Salomon', 'hi': 'सुलेमान', 'it': 'Salomone', 'ur': 'سلیمان'}, false),
    ProphetEntry('ilyas', {'ar': 'إلياس', 'en': 'Ilyas', 'es': 'Elías', 'fa': 'الیاس', 'fr': 'Élie', 'hi': 'इलियास', 'it': 'Elia', 'ur': 'الیاس'}, false),
    ProphetEntry('alyasa', {'ar': 'اليسع', 'en': 'Al-Yasa', 'es': 'Eliseo', 'fa': 'الیسع', 'fr': 'Élisée', 'hi': 'अल-यसा', 'it': 'Eliseo', 'ur': 'الیسع'}, false),
    ProphetEntry('yunus', {'ar': 'يونس', 'en': 'Yunus', 'es': 'Jonás', 'fa': 'یونس', 'fr': 'Jonas', 'hi': 'यूनुस', 'it': 'Giona', 'ur': 'یونس'}, false),
    ProphetEntry('zakariya', {'ar': 'زكريا', 'en': 'Zakariya', 'es': 'Zacarías', 'fa': 'زکریا', 'fr': 'Zacharie', 'hi': 'ज़करिया', 'it': 'Zaccaria', 'ur': 'زکریا'}, false),
    ProphetEntry('yahya', {'ar': 'يحيى', 'en': 'Yahya', 'es': 'Juan', 'fa': 'یحیی', 'fr': 'Yahya', 'hi': 'यह्या', 'it': 'Giovanni', 'ur': 'یحییٰ'}, false),
    ProphetEntry('isa', {'ar': 'عيسى', 'en': 'Isa', 'es': 'Jesús', 'fa': 'عیسی', 'fr': 'Jésus', 'hi': 'ईसा', 'it': 'Gesù', 'ur': 'عیسیٰ'}, false),
    ProphetEntry('muhammad', {'ar': 'محمد ﷺ', 'en': 'Muhammad ﷺ', 'es': 'Mahoma ﷺ', 'fa': 'محمد ﷺ', 'fr': 'Muhammad ﷺ', 'hi': 'मुहम्मद ﷺ', 'it': 'Muhammad ﷺ', 'ur': 'محمد ﷺ'}, false),
  ];
}
