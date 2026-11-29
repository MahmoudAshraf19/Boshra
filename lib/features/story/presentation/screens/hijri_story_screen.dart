import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import '../../../../core/utils/date_text.dart';
import '../../../sadaqa/presentation/screens/sadaqa_jariya_screen.dart';
import '../../../tracker/data/hijri_calendar.dart';
import '../../data/hijri_stories.dart';

/// "Story of the Hijri day": the dated event (or a short, well-known benefit) of the day, with the
/// sunnah of the day underneath. Browse the previous / next days with the arrows.
class HijriStoryScreen extends StatefulWidget {
  const HijriStoryScreen({super.key});

  @override
  State<HijriStoryScreen> createState() => _HijriStoryScreenState();
}

class _HijriStoryScreenState extends State<HijriStoryScreen> {
  int _offset = 0;
  bool _ready = false;

  bool get _ar => Localizations.localeOf(context).languageCode == 'ar';
  String t(String ar, String en) => _ar ? ar : en;

  @override
  void initState() {
    super.initState();
    HijriCalendar.load().then((_) {
      if (mounted) setState(() => _ready = true);
    });
  }

  DateTime get _date {
    final n = DateTime.now();
    return DateTime(n.year, n.month, n.day + _offset);
  }

  Future<void> _share(HijriStory s, String hijri) async {
    final code = await SadaqaJariyaScreen.inviteCode();
    final src = s.source == null ? '' : '\n(${s.source})';
    await Share.share('$hijri\n${s.title}\n\n${s.body}$src\n\n${SadaqaJariyaScreen.link(code)}');
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    if (!_ready) return const Scaffold(body: Center(child: CircularProgressIndicator()));
    final d = _date;
    final h = HijriCalendar.fromGregorian(d);
    final story = HijriStories.forDay(d, _ar);
    final hijri = '${h.day} ${HijriCalendar.monthName(h.month, _ar)} ${h.year} ${t('هـ', 'AH')}';

    return Scaffold(
      appBar: AppBar(title: Text(t('قصة اليوم الهجري', 'Story of the Hijri day'))),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Row(children: [
            IconButton(onPressed: _offset <= -60 ? null : () => setState(() => _offset--), icon: Icon(rtl ? Icons.chevron_right_rounded : Icons.chevron_left_rounded)),
            Expanded(
              child: Column(children: [
                Text(hijri, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold)),
                Text('${DateText.weekday(d, _ar)} · ${DateText.date(d, _ar)}', style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5)),
              ]),
            ),
            IconButton(onPressed: _offset >= 60 ? null : () => setState(() => _offset++), icon: Icon(rtl ? Icons.chevron_left_rounded : Icons.chevron_right_rounded)),
          ]),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(26),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: story.isEvent ? [const Color(0xFF3E2A6B), const Color(0xFF1F3A5C)] : [const Color(0xFF1F5A3A), const Color(0xFF2F7A4F)],
              ),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(story.isEvent ? t('حدث في مثل هذا اليوم', 'On this day') : t('فائدة اليوم', 'Benefit of the day'),
                  style: const TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 8),
              Text(story.title, style: const TextStyle(color: Colors.white, fontSize: 23, fontWeight: FontWeight.bold, height: 1.35)),
              const SizedBox(height: 12),
              Text(story.body, style: const TextStyle(color: Colors.white, fontSize: 16.5, height: 1.75)),
              if (story.source != null) ...[
                const SizedBox(height: 10),
                Text('— ${story.source}', style: const TextStyle(color: Color(0xFFE9C46A), fontSize: 13.5)),
              ],
            ]),
          ),
          if (story.extra != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(color: cs.surfaceContainerLow, borderRadius: BorderRadius.circular(18)),
              child: Text(story.extra!, style: const TextStyle(height: 1.5)),
            ),
          ],
          const SizedBox(height: 14),
          FilledButton.icon(
            onPressed: () => _share(story, hijri),
            icon: const Icon(Icons.share_rounded),
            label: Text(t('شارك هذه الفائدة', 'Share this')),
          ),
          const SizedBox(height: 10),
          Text(
            t('التاريخ الهجري تقريبي وقد يختلف يومًا عن إعلان الجهات الرسمية. أخبار الوقائع التاريخية على المشهور عند المؤرخين.',
                'Hijri dates are approximate and may differ by a day from official announcements. Historical dates follow the best-known accounts.'),
            style: TextStyle(fontSize: 11.5, color: cs.onSurfaceVariant, height: 1.4),
          ),
        ],
      ),
    );
  }
}
