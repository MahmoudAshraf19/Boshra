import 'package:flutter/material.dart';
import 'package:boshra/core/utils/app_locale_utils.dart';
import 'package:boshra/l10n/app_localizations.dart';
import '../../../tracker/data/hijri_calendar.dart';
import '../../data/hijri_stories.dart';
import '../screens/hijri_story_screen.dart';

/// Compact Home card: today's Hijri date + the story / benefit of the day. Tap → full screen.
class HijriStoryCard extends StatefulWidget {
  const HijriStoryCard({super.key});

  @override
  State<HijriStoryCard> createState() => _HijriStoryCardState();
}

class _HijriStoryCardState extends State<HijriStoryCard> {
  bool _ready = false;

  @override
  void initState() {
    super.initState();
    HijriCalendar.load().then((_) {
      if (mounted) setState(() => _ready = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    if (!_ready) return const SizedBox.shrink();
    final l10n = AppLocalizations.of(context)!;
    final lang = Localizations.localeOf(context).languageCode;
    final ar = lang == 'ar';
    final now = DateTime.now();
    final h = HijriCalendar.fromGregorian(now);
    final s = HijriStories.forDay(now, ar);
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HijriStoryScreen())),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(colors: s.isEvent ? [const Color(0xFF3E2A6B), const Color(0xFF1F3A5C)] : [const Color(0xFF1F5A3A), const Color(0xFF2F7A4F)]),
          ),
          child: Row(children: [
            Text(s.isEvent ? '📜' : '🌙', style: const TextStyle(fontSize: 30)),
            const SizedBox(width: 12),
            Expanded(
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('${h.day} ${AppLocaleUtils.hijriMonthName(h.month, lang)} ${h.year} ${l10n.hijriEraSuffix}',
                    style: const TextStyle(color: Colors.white70, fontSize: 11.5)),
                const SizedBox(height: 2),
                Text(s.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                const SizedBox(height: 2),
                Text(s.body, maxLines: 2, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 12.5, height: 1.35)),
              ]),
            ),
            Icon(Icons.chevron_right_rounded, color: cs.onPrimary.withValues(alpha: 0.8)),
          ]),
        ),
      ),
    );
  }
}
