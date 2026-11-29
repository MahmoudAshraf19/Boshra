قصص الأنبياء — سيدنا نوح
==========================
1) انسخ المجلدات فوق المشروع (lib/ و assets/) — الملف المعدّل الوحيد: lib/features/more/presentation/screens/more_screen.dart
2) في pubspec.yaml ضيف تحت flutter: assets:
     - assets/prophets/noah/
3) flutter pub get ثم شغّل التطبيق.
اللغات: العربي والإنجليزي جاهزين، وباقي اللغات (es, fa, fr, hi, it, ur) بترجع للإنجليزي تلقائيًا.
للترجمة: زوّد العناصر بنفس ترتيب [ar, en, es, fa, fr, hi, it, ur] في:
  lib/features/prophets/data/prophets_i18n.dart  (واجهة)
  lib/features/prophets/data/prophets_data.dart  (أسماء الأنبياء)
  lib/features/prophets/data/noah_content.dart   (السرد + معاني الآيات)
