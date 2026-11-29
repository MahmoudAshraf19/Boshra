import 'package:flutter/material.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../data/hifz_models.dart';
import '../../data/hifz_store.dart';
import '../widgets/hifz_flow.dart';
import '../widgets/hifz_widgets.dart';

/// Daily targets, reminder times and learning preferences.
class HifzSettingsScreen extends StatefulWidget {
  const HifzSettingsScreen({super.key});

  @override
  State<HifzSettingsScreen> createState() => _HifzSettingsScreenState();
}

class _HifzSettingsScreenState extends State<HifzSettingsScreen> {
  final _store = HifzStore.instance;
  late HifzSettings _s = HifzSettings();
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    _store.load().then((_) {
      _s = HifzSettings.fromJson(_store.settings.toJson());
      if (mounted) setState(() => _ready = true);
    });
  }

  Future<void> _save() async {
    await _store.updateSettings(_s);
    hifzReschedule();
  }

  Widget _time(String title, bool on, int h, int m, ValueChanged<bool> onOn, void Function(int, int) onTime) {
    final ar = context.isAr;
    return Column(children: [
      SwitchListTile(contentPadding: EdgeInsets.zero, title: Text(title), value: on, onChanged: onOn),
      if (on)
        ListTile(
          contentPadding: const EdgeInsetsDirectional.only(start: 16),
          leading: const Icon(Icons.schedule_rounded),
          title: Text(context.qt('الوقت', 'Time')),
          trailing: Text(hifzTimeLabel(h, m, ar), style: const TextStyle(fontWeight: FontWeight.bold)),
          onTap: () async {
            final t = await pickHifzTime(context, h, m);
            if (t != null) onTime(t.hour, t.minute);
          },
        ),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.qt('إعدادات الحفظ', 'Memorisation settings')), centerTitle: true),
      body: !_ready ? const Center(child: CircularProgressIndicator()) : _body(context),
    );
  }

  Widget _body(BuildContext context) {
    final ar = context.isAr;
    return ListView(padding: const EdgeInsets.all(20), children: [
      HifzSectionTitle(context.qt('الأهداف اليومية', 'Daily targets')),
      Text(context.qt('الحفظ الجديد (دون هدف): ${hifzAyahsLabel(_s.dailyNew, true)} يوميًا', 'New memorisation (no goal): ${hifzAyahsLabel(_s.dailyNew, false)} / day')),
      Slider(value: _s.dailyNew.toDouble(), min: 1, max: 30, divisions: 29, label: '${_s.dailyNew}', onChanged: (v) => setState(() => _s.dailyNew = v.round()), onChangeEnd: (_) => _save()),
      Text(context.qt('المقاطع في كل جلسة مراجعة: ${qNum(_s.reviewPerSession, true)}', 'Portions per review session: ${_s.reviewPerSession}')),
      Slider(value: _s.reviewPerSession.toDouble(), min: 5, max: 60, divisions: 11, label: '${_s.reviewPerSession}', onChanged: (v) => setState(() => _s.reviewPerSession = v.round()), onChangeEnd: (_) => _save()),
      Text(context.qt('أطول فاصل بين مراجعتين: ${qNum(_s.maxInterval, true)} يومًا', 'Longest gap between reviews: ${_s.maxInterval} days')),
      Slider(value: _s.maxInterval.toDouble(), min: 14, max: 180, divisions: 83, label: '${_s.maxInterval}', onChanged: (v) => setState(() => _s.maxInterval = v.round()), onChangeEnd: (_) => _save()),
      HifzSectionTitle(context.qt('أثناء الحفظ والمراجعة', 'While learning')),
      Text(context.qt('تكرار سماع الآية: ${qNum(_s.repeatListen, true)} مرات', 'Times each ayah repeats: ${_s.repeatListen}')),
      Slider(value: _s.repeatListen.toDouble(), min: 1, max: 10, divisions: 9, label: '${_s.repeatListen}', onChanged: (v) => setState(() => _s.repeatListen = v.round()), onChangeEnd: (_) => _save()),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(context.qt('تلميح في المراجعة', 'Hint in reviews')),
        subtitle: Text(context.qt('عرض أول كلمات المقطع قبل التسميع.', 'Show the first words of the portion before reciting.')),
        value: _s.hint,
        onChanged: (v) {
          setState(() => _s.hint = v);
          _save();
        },
      ),
      HifzSectionTitle(context.qt('التذكيرات والتشجيع', 'Reminders & encouragement')),
      _time(context.qt('وردك الجديد كل صباح', 'Daily new-portion reminder'), _s.planOn, _s.planH, _s.planM, (v) {
        setState(() => _s.planOn = v);
        _save();
      }, (h, m) {
        setState(() {
          _s.planH = h;
          _s.planM = m;
        });
        _save();
      }),
      _time(context.qt('تذكير المراجعة', 'Review reminder'), _s.reviewOn, _s.reviewH, _s.reviewM, (v) {
        setState(() => _s.reviewOn = v);
        _save();
      }, (h, m) {
        setState(() {
          _s.reviewH = h;
          _s.reviewM = m;
        });
        _save();
      }),
      _time(context.qt('حماية سلسلة الأيام (إن لم تراجع)', 'Streak protection (if you have not practised)'), _s.streakOn, _s.streakH, _s.streakM, (v) {
        setState(() => _s.streakOn = v);
        _save();
      }, (h, m) {
        setState(() {
          _s.streakH = h;
          _s.streakM = m;
        });
        _save();
      }),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(context.qt('رسائل «اشتقنا إليك» بعد الانقطاع', '“We miss you” after a break')),
        subtitle: Text(context.qt('تذكير لطيف بعد ٢ و٤ و٧ و١٤ يومًا بلا مراجعة.', 'A gentle nudge after 2, 4, 7, 14 days without review.')),
        value: _s.comebackOn,
        onChanged: (v) {
          setState(() => _s.comebackOn = v);
          _save();
        },
      ),
      const SizedBox(height: 8),
      Text(ar ? 'كل تذكير يحمل حديثًا أو آية تشجيعية، ويُلغى تلقائيًا إن كنت قد أنجزت ما يخصه.' : 'Each reminder carries an encouraging hadith or verse, and is cancelled automatically once you have done what it asks.',
          style: TextStyle(fontSize: 12, color: Theme.of(context).colorScheme.onSurfaceVariant)),
    ]);
  }
}
