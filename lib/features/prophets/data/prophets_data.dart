/// A prophet in the "Stories of the Prophets" list.
/// [name] follows the order [ar, en, es, fa, fr, hi, it, ur]
/// (missing languages fall back to English).
class ProphetEntry {
  final String id;
  final List<String> name;
  final bool ready;
  const ProphetEntry(this.id, this.name, {this.ready = false});
}

/// Chronological list, from Adam to Muhammad (peace be upon them).
/// Only Noah is open for now; the rest are locked ("soon").
class ProphetsData {
  ProphetsData._();

  static const List<ProphetEntry> all = [
    ProphetEntry('adam', ['آدم', 'Adam']),
    ProphetEntry('idris', ['إدريس', 'Idris (Enoch)']),
    ProphetEntry('nuh', ['نوح', 'Noah (Nuh)'], ready: true),
    ProphetEntry('hud', ['هود', 'Hud']),
    ProphetEntry('salih', ['صالح', 'Salih']),
    ProphetEntry('ibrahim', ['إبراهيم', 'Abraham (Ibrahim)']),
    ProphetEntry('lut', ['لوط', 'Lot (Lut)']),
    ProphetEntry('ismail', ['إسماعيل', "Ishmael (Isma'il)"]),
    ProphetEntry('ishaq', ['إسحاق', 'Isaac (Ishaq)']),
    ProphetEntry('yaqub', ['يعقوب', "Jacob (Ya'qub)"]),
    ProphetEntry('yusuf', ['يوسف', 'Joseph (Yusuf)']),
    ProphetEntry('ayyub', ['أيوب', 'Job (Ayyub)']),
    ProphetEntry('shuayb', ['شعيب', "Shu'ayb"]),
    ProphetEntry('musa', ['موسى', 'Moses (Musa)']),
    ProphetEntry('harun', ['هارون', 'Aaron (Harun)']),
    ProphetEntry('dhulkifl', ['ذو الكفل', 'Dhul-Kifl']),
    ProphetEntry('dawud', ['داود', 'David (Dawud)']),
    ProphetEntry('sulayman', ['سليمان', 'Solomon (Sulayman)']),
    ProphetEntry('ilyas', ['إلياس', 'Elijah (Ilyas)']),
    ProphetEntry('alyasa', ['اليسع', "Elisha (Al-Yasa')"]),
    ProphetEntry('yunus', ['يونس', 'Jonah (Yunus)']),
    ProphetEntry('zakariyya', ['زكريا', 'Zechariah (Zakariyya)']),
    ProphetEntry('yahya', ['يحيى', 'John (Yahya)']),
    ProphetEntry('isa', ['عيسى', 'Jesus (Isa)']),
    ProphetEntry('muhammad', ['محمد', 'Muhammad']),
  ];
}
