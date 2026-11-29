import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../../quran/data/quran_meta.dart';
import '../../../quran/presentation/screens/khatma_screen.dart';
import '../../data/hifz_models.dart';
import '../../data/hifz_store.dart';
import '../widgets/hifz_flow.dart';
import '../widgets/hifz_widgets.dart';

enum _Range { amma, juz2930, full, juzRange, surahRange }

/// "I want to memorise X by date Y" — the calculator that answers "how much per day?",
/// and the plan the daily reminders and the home screen follow.
class HifzGoalScreen extends StatefulWidget {
  const HifzGoalScreen({super.key});

  @override
  State<HifzGoalScreen> createState() => _HifzGoalScreenState();
}

class _HifzGoalScreenState extends State<HifzGoalScreen> {
  final _store = HifzStore.instance;

  _Range _range = _Range.amma;
  int _juzA = 30;
  int _juzB = 30;
  int _surahA = 78;
  int _surahB = 114;
  bool _backward = true;
  bool _byDate = true;
  DateTime _deadline = HifzDates.addDays(HifzDates.today(), 90);
  double _perDay = 5;
  final Set<int> _rest = {};
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _store.load().then((_) {
      final g = _store.goal;
      if (g != null) {
        _backward = g.backward;
        _deadline = HifzDates.parse(g.deadlineKey);
        _rest
          ..clear()
          ..addAll(g.rest);
        // map the saved range back onto the controls
        final (s1, _) = QuranMeta.fromGlobal(g.startGlobal);
        final (s2, _) = QuranMeta.fromGlobal(g.endGlobal);
        if (g.startGlobal == 1 && g.endGlobal == QuranMeta.totalAyahs) {
          _range = _Range.full;
        } else if (g.startGlobal == HifzStore.juzStartGlobal(30) && g.endGlobal == QuranMeta.totalAyahs) {
          _range = _Range.amma;
        } else if (g.startGlobal == HifzStore.juzStartGlobal(29) && g.endGlobal == QuranMeta.totalAyahs) {
          _range = _Range.juz2930;
        } else {
          _range = _Range.surahRange;
          _surahA = s1;
          _surahB = s2;
        }
      }
      if (mounted) setState(() => _ready = true);
    });
  }

  (int, int) _bounds() {
    switch (_range) {
      case _Range.amma:
        return (HifzStore.juzStartGlobal(30), QuranMeta.totalAyahs);
      case _Range.juz2930:
        return (HifzStore.juzStartGlobal(29), QuranMeta.totalAyahs);
      case _Range.full:
        return (1, QuranMeta.totalAyahs);
      case _Range.juzRange:
        final a = math.min(_juzA, _juzB), b = math.max(_juzA, _juzB);
        return (HifzStore.juzStartGlobal(a), HifzStore.juzEndGlobal(b));
      case _Range.surahRange:
        final a = math.min(_surahA, _surahB), b = math.max(_surahA, _surahB);
        return (QuranMeta.globalAyah(a, 1), QuranMeta.globalAyah(b, QuranMeta.ayahCount(b)));
    }
  }

  int _studyDays(DateTime from, DateTime to) {
    var n = 0;
    var d = from;
    var guard = 0;
    while (!d.isAfter(to) && guard++ < 3000) {
      if (!_rest.contains(d.weekday)) n++;
      d = HifzDates.addDays(d, 1);
    }
    return n;
  }

  /// The date on which [need] study days (counting today) have been completed.
  DateTime _finishAfter(int need) {
    var d = HifzDates.today();
    var n = 0;
    var guard = 0;
    while (guard++ < 4000) {
      if (!_rest.contains(d.weekday)) {
        n++;
        if (n >= need) return d;
      }
      d = HifzDates.addDays(d, 1);
    }
    return d;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.qt('هدف الحفظ', 'Memorisation goal')), centerTitle: true),
      body: !_ready ? const Center(child: CircularProgressIndicator()) : _body(context),
    );
  }

  Widget _body(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final ar = context.isAr;
    final (a, b) = _bounds();
    final total = b - a + 1;
    final done = _store.memorizedInRange(a, b);
    final remaining = total - done;
    final today = HifzDates.today();

    int perDay;
    DateTime deadline;
    int days;
    if (remaining <= 0) {
      perDay = 0;
      deadline = today;
      days = 0;
    } else if (_byDate) {
      deadline = _deadline.isBefore(today) ? today : _deadline;
      days = math.max(1, _studyDays(today, deadline));
      perDay = (remaining / days).ceil();
    } else {
      perDay = _perDay.round();
      days = (remaining / perDay).ceil();
      deadline = _finishAfter(days);
    }
    final newMin = perDay * 2.5;
    final avgMem = done + remaining / 2;
    final revMin = (avgMem / 7) * 0.25;
    final minutes = (newMin + revMin).round();

    Widget range(_Range r, String label) => ChoiceChip(label: Text(label), selected: _range == r, onSelected: (_) => setState(() {
          _range = r;
          if (r == _Range.amma) _backward = true;
          if (r == _Range.full) _backward = false;
        }));

    return ListView(padding: const EdgeInsets.all(20), children: [
      if (_store.goal != null) _currentGoal(context),
      HifzSectionTitle(context.qt('ماذا تريد أن تحفظ؟', 'What do you want to memorise?')),
      Wrap(spacing: 8, runSpacing: 8, children: [
        range(_Range.amma, context.qt('جزء عمّ', 'Juz Amma')),
        range(_Range.juz2930, context.qt('الجزآن ٢٩ و٣٠', 'Juz 29 & 30')),
        range(_Range.full, context.qt('القرآن كاملًا', 'The whole Quran')),
        range(_Range.juzRange, context.qt('من جزء إلى جزء', 'Juz range')),
        range(_Range.surahRange, context.qt('من سورة إلى سورة', 'Surah range')),
      ]),
      if (_range == _Range.juzRange) ...[
        const SizedBox(height: 10),
        Row(children: [
          Expanded(child: _juzDrop(context.qt('من جزء', 'From juz'), _juzA, (v) => setState(() => _juzA = v))),
          const SizedBox(width: 10),
          Expanded(child: _juzDrop(context.qt('إلى جزء', 'To juz'), _juzB, (v) => setState(() => _juzB = v))),
        ]),
      ],
      if (_range == _Range.surahRange) ...[
        const SizedBox(height: 10),
        Row(children: [
          Expanded(
            child: OutlinedButton(
              onPressed: () async {
                final s = await showHifzSurahPicker(context, selected: _surahA);
                if (s != null) setState(() => _surahA = s);
              },
              child: Text(hifzSurahName(_surahA, ar), overflow: TextOverflow.ellipsis),
            ),
          ),
          const Padding(padding: EdgeInsets.symmetric(horizontal: 8), child: Icon(Icons.arrow_forward_rounded, size: 18)),
          Expanded(
            child: OutlinedButton(
              onPressed: () async {
                final s = await showHifzSurahPicker(context, selected: _surahB);
                if (s != null) setState(() => _surahB = s);
              },
              child: Text(hifzSurahName(_surahB, ar), overflow: TextOverflow.ellipsis),
            ),
          ),
        ]),
      ],
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(context.qt('ابدأ من آخر النطاق', 'Start from the end of the range')),
        subtitle: Text(context.qt('الطريقة المعتادة للمبتدئين: من الناس إلى النبأ (سور قصيرة أولًا).', 'The common path for beginners: from An-Nas back to An-Naba (short surahs first).')),
        value: _backward,
        onChanged: (v) => setState(() => _backward = v),
      ),
      HifzSectionTitle(context.qt('الوقت الذي تحتاجه', 'Your timeframe')),
      SegmentedButton<bool>(
        segments: [
          ButtonSegment(value: true, icon: const Icon(Icons.event_rounded), label: Text(context.qt('أحدّد التاريخ', 'I pick a date'))),
          ButtonSegment(value: false, icon: const Icon(Icons.speed_rounded), label: Text(context.qt('أحدّد وردي اليومي', 'I pick my daily pace'))),
        ],
        selected: {_byDate},
        onSelectionChanged: (s) => setState(() => _byDate = s.first),
      ),
      const SizedBox(height: 10),
      if (_byDate)
        ListTile(
          contentPadding: EdgeInsets.zero,
          leading: const Icon(Icons.event_available_rounded),
          title: Text(context.qt('أريد أن أنهي بحلول', 'I want to finish by')),
          subtitle: Text(hifzDateLabel(_deadline, ar)),
          trailing: const Icon(Icons.edit_calendar_rounded),
          onTap: () async {
            final d = await showDatePicker(
              context: context,
              initialDate: _deadline.isBefore(today) ? today : _deadline,
              firstDate: today,
              lastDate: HifzDates.addDays(today, 365 * 8),
            );
            if (d != null) setState(() => _deadline = d);
          },
        )
      else ...[
        Text(context.qt('وردي: ${hifzAyahsLabel(_perDay.round(), true)} يوميًا', 'My pace: ${hifzAyahsLabel(_perDay.round(), false)} per day')),
        Slider(value: _perDay, min: 1, max: 30, divisions: 29, label: '${_perDay.round()}', onChanged: (v) => setState(() => _perDay = v)),
      ],
      const SizedBox(height: 4),
      Text(context.qt('أيام الراحة (بلا حفظ جديد)', 'Rest days (no new memorisation)'), style: TextStyle(color: cs.onSurfaceVariant, fontSize: 13)),
      const SizedBox(height: 6),
      Wrap(spacing: 6, runSpacing: 6, children: [
        for (final d in const [
          (DateTime.saturday, 'السبت', 'Sat'),
          (DateTime.sunday, 'الأحد', 'Sun'),
          (DateTime.monday, 'الاثنين', 'Mon'),
          (DateTime.tuesday, 'الثلاثاء', 'Tue'),
          (DateTime.wednesday, 'الأربعاء', 'Wed'),
          (DateTime.thursday, 'الخميس', 'Thu'),
          (DateTime.friday, 'الجمعة', 'Fri'),
        ])
          FilterChip(
            label: Text(ar ? d.$2 : d.$3),
            selected: _rest.contains(d.$1),
            onSelected: (v) => setState(() {
              if (v) {
                _rest.add(d.$1);
              } else {
                _rest.remove(d.$1);
              }
            }),
          ),
      ]),
      HifzSectionTitle(context.qt('خطتك', 'Your plan')),
      HifzCard(
        child: remaining <= 0
            ? Text(context.qt('هذا النطاق محفوظ بالكامل عندك بالفعل 🎉 اختر نطاقًا آخر.', 'You already memorised this whole range 🎉 Pick another one.'))
            : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                _line(Icons.menu_book_rounded, context.qt('المطلوب', 'Total'), '${hifzAyahsLabel(total, ar)}  ·  ${context.qt('محفوظ', 'done')} ${qNum(done, ar)}'),
                _line(Icons.flag_rounded, context.qt('المتبقي', 'Remaining'), hifzAyahsLabel(remaining, ar)),
                _line(Icons.today_rounded, context.qt('وردك الجديد', 'New each day'), '${hifzAyahsLabel(perDay, ar)}  (≈ ${qNum((perDay / 15).toStringAsFixed(1), ar)} ${context.qt('صفحة', 'page')})'),
                _line(Icons.event_available_rounded, context.qt('تنتهي في', 'Finish'), '${hifzDateLabel(deadline, ar)}  ·  ${qNum(days, ar)} ${context.qt('يوم دراسة', 'study days')}'),
                _line(Icons.timer_rounded, context.qt('الوقت اليومي', 'Daily time'), '≈ ${qNum(minutes, ar)} ${context.qt('دقيقة (تقديري)', 'min (estimate)')}'),
                if (perDay > 12)
                  Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(context.qt('⚠ الورد كبير — للثبات ننصح بأقل من ١٢ آية يوميًا. مدّد المدة قليلًا.', '⚠ That is a heavy pace — we recommend under 12 ayahs a day. Consider a longer timeframe.'),
                        style: const TextStyle(color: Color(0xFFD08A2E))),
                  ),
              ]),
      ),
      const SizedBox(height: 16),
      FilledButton.icon(
        style: FilledButton.styleFrom(minimumSize: const Size.fromHeight(54)),
        icon: const Icon(Icons.check_rounded),
        label: Text(_store.goal == null ? context.qt('اعتمد الهدف', 'Set the goal') : context.qt('حدّث الهدف', 'Update the goal'), style: const TextStyle(fontSize: 16)),
        onPressed: remaining <= 0
            ? null
            : () async {
                final old = _store.goal;
                await _store.setGoal(HifzGoal(
                  startGlobal: a,
                  endGlobal: b,
                  deadlineKey: HifzDates.key(deadline),
                  startedKey: old != null && old.startGlobal == a && old.endGlobal == b ? old.startedKey : HifzDates.key(today),
                  backward: _backward,
                  rest: _rest.toList(),
                ));
                await _store.flush();
                hifzReschedule();
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.qt('تم اعتماد هدفك — وسنذكّرك بوردك كل يوم 💚', 'Goal set — we will remind you every day 💚'))));
                  Navigator.pop(context);
                }
              },
      ),
      if (_store.goal != null)
        TextButton(
          onPressed: () async {
            await _store.setGoal(null);
            await _store.flush();
            hifzReschedule();
            if (mounted) Navigator.pop(context);
          },
          child: Text(context.qt('حذف الهدف', 'Remove goal'), style: TextStyle(color: cs.error)),
        ),
      HifzSectionTitle(context.qt('وأيضًا', 'Also')),
      ListTile(
        contentPadding: EdgeInsets.zero,
        leading: const Icon(Icons.auto_stories_rounded),
        title: Text(context.qt('ختمة قراءة القرآن', 'Quran reading khatma')),
        subtitle: Text(context.qt('خطة لختم التلاوة في المدة التي تناسبك.', 'A plan to finish reading the Quran in the time that suits you.')),
        trailing: const Icon(Icons.chevron_right_rounded),
        onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const KhatmaScreen())),
      ),
    ]);
  }

  Widget _juzDrop(String label, int v, ValueChanged<int> on) => InputDecorator(
        decoration: InputDecoration(labelText: label, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)), isDense: true),
        child: DropdownButtonHideUnderline(
          child: DropdownButton<int>(
            value: v,
            isExpanded: true,
            items: [for (var j = 1; j <= 30; j++) DropdownMenuItem(value: j, child: Text(qNum(j, context.isAr)))],
            onChanged: (x) => on(x ?? v),
          ),
        ),
      );

  Widget _line(IconData i, String k, String v) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Icon(i, size: 20, color: Theme.of(context).colorScheme.primary),
          const SizedBox(width: 10),
          Text('$k: ', style: TextStyle(color: Theme.of(context).colorScheme.onSurfaceVariant)),
          Expanded(child: Text(v, style: const TextStyle(fontWeight: FontWeight.w600))),
        ]),
      );

  Widget _currentGoal(BuildContext context) {
    final ar = context.isAr;
    final st = _store.goalStatus();
    if (st == null) return const SizedBox.shrink();
    final ahead = st.delta;
    return HifzCard(
      color: hifzGold.withValues(alpha: 0.14),
      child: Row(children: [
        HifzRing(
          value: st.progress,
          size: 84,
          stroke: 8,
          color: hifzGreen,
          child: Text(hifzPercent(st.progress, ar), style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
        const SizedBox(width: 14),
        Expanded(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(context.qt('هدفك الحالي', 'Your current goal'), style: const TextStyle(fontWeight: FontWeight.bold)),
            Text('${qNum(st.done, ar)} / ${qNum(st.total, ar)} ${context.qt('آية', 'ayahs')}'),
            Text(
                st.finished
                    ? context.qt('مكتمل 🎉', 'Complete 🎉')
                    : (ahead >= 0
                        ? context.qt('متقدّم بـ ${hifzAyahsLabel(ahead, true)}', 'Ahead by ${hifzAyahsLabel(ahead, false)}')
                        : context.qt('متأخر ${hifzAyahsLabel(-ahead, true)}', 'Behind by ${hifzAyahsLabel(-ahead, false)}')),
                style: TextStyle(color: ahead >= 0 ? hifzGreen : const Color(0xFFD08A2E), fontWeight: FontWeight.w600)),
          ]),
        ),
      ]),
    );
  }
}
