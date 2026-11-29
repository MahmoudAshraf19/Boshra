import 'package:flutter/material.dart';

import '../../data/noah/noah_story.dart';
import '../../data/prophets_i18n.dart';

/// Shared colours + small widgets for the prophets feature.
class PC {
  PC._();
  static const Color bg0 = Color(0xFF060A16);
  static const Color bg1 = Color(0xFF0D1428);
  static const Color card = Color(0xFF121B36);
  static const Color gold = Color(0xFFE6C877);
  static const Color noor = Color(0xFFFFF1C2);
  static const Color teal = Color(0xFF3DDC97);
  static const Color sea = Color(0xFF4CC9F0);
}

IconData badgeIcon(String id) {
  switch (id) {
    case 'first':
      return Icons.flag_rounded;
    case 'patient':
      return Icons.hourglass_bottom_rounded;
    case 'builder':
      return Icons.construction_rounded;
    case 'pairs':
      return Icons.pets_rounded;
    case 'scholar':
      return Icons.school_rounded;
    case 'stars':
      return Icons.stars_rounded;
    default:
      return Icons.emoji_events_rounded;
  }
}

class StarsRow extends StatelessWidget {
  final int value;
  final int max;
  final double size;
  const StarsRow({super.key, required this.value, this.max = 3, this.size = 18});

  @override
  Widget build(BuildContext context) => Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          for (var i = 0; i < max; i++)
            Icon(i < value ? Icons.star_rounded : Icons.star_border_rounded,
                size: size, color: i < value ? PC.gold : Colors.white24),
        ],
      );
}

/// Shows a snackbar for freshly earned badges.
void showBadgeToast(BuildContext context, List<String> ids) {
  if (ids.isEmpty || !context.mounted) return;
  final lang = PL.code(context);
  final names = <String>[];
  for (final id in ids) {
    for (final b in NoahStory.badges) {
      if (b.id == id) names.add(PL.pick(b.title, lang));
    }
  }
  if (names.isEmpty) return;
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(
      backgroundColor: const Color(0xFF1B2547),
      behavior: SnackBarBehavior.floating,
      content: Row(children: [
        const Icon(Icons.emoji_events_rounded, color: PC.gold),
        const SizedBox(width: 10),
        Expanded(
          child: Text('${PL.ui(context, 'earned_badge')}  ${names.join(' • ')}',
              style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700)),
        ),
      ]),
    ));
}
