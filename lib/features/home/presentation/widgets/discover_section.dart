import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../ghazawat/presentation/screens/ghazawat_screen.dart';
import '../../../ibtada/data/ib_i18n.dart';
import '../../../ibtada/presentation/screens/ibtada_home_screen.dart';
import '../../../prophets/data/prophets_i18n.dart';
import '../../../prophets/presentation/screens/prophets_screen.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../../story/presentation/widgets/hijri_story_card.dart';
import 'daily_fun_card.dart';

/// "Discover": everything that is nice to have but not a daily tool.
/// Story of the Hijri day, today's challenges (quiz / Name of the day / Friday chest)
/// and the three explore tiles (Prophets of Allah, Prophet's Campaigns, Ibtada).
///
/// On Fridays the home screen shows [DailyFunCard] higher up (right after Quick access),
/// so it passes [showDailyFun] = false here to avoid showing it twice.
class DiscoverSection extends StatelessWidget {
  final bool showDailyFun;

  const DiscoverSection({super.key, this.showDailyFun = true});

  @override
  Widget build(BuildContext context) {
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;
    final code = Localizations.localeOf(context).languageCode;

    void open(Widget screen) =>
        Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

    final tiles = <_ExploreItem>[
      _ExploreItem(
        title: PL.ui(context, 'hub_title'),
        icon: Icons.auto_stories_rounded,
        gradient: const [Color(0xFF16324A), Color(0xFF2A627A)],
        onTap: () => open(const ProphetsScreen()),
      ),
      _ExploreItem(
        title: switch (code) {
          'ar' => 'غزوات الرسول ﷺ',
          'fa' => 'غزوات پیامبر ﷺ',
          'ur' => 'غزواتِ رسول ﷺ',
          'fr' => 'Les batailles du Prophète ﷺ',
          'es' => 'Campañas del Profeta ﷺ',
          _ => 'Prophet’s Campaigns ﷺ',
        },
        icon: Icons.military_tech_rounded,
        gradient: const [Color(0xFF7A2E2E), Color(0xFFB5533C)],
        onTap: () => open(const GhazawatScreen()),
      ),
      _ExploreItem(
        title: Ib.t(context, 'btn'),
        icon: Icons.child_care_rounded,
        gradient: [
          AppColors.lightGoldenAccent,
          Color.lerp(AppColors.lightGoldenAccent, Colors.orange, 0.45)!,
        ],
        onTap: () => open(const IbtadaHomeScreen()),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.only(top: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.fromSTEB(20, 6, 20, 12),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.lightGoldenAccent.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.travel_explore_rounded, color: AppColors.lightGoldenAccent, size: 18),
                ),
                const SizedBox(width: 10),
                Text(
                  context.qt('اكتشف', 'Discover'),
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: textColor),
                ),
              ],
            ),
          ),
          const HijriStoryCard(),
          if (showDailyFun) const DailyFunCard(),
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 20, vertical: 6),
            child: Row(
              children: [
                for (int i = 0; i < tiles.length; i++) ...[
                  if (i > 0) const SizedBox(width: 10),
                  Expanded(child: _ExploreTile(item: tiles[i])),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ExploreItem {
  final String title;
  final IconData icon;
  final List<Color> gradient;
  final VoidCallback onTap;

  const _ExploreItem({
    required this.title,
    required this.icon,
    required this.gradient,
    required this.onTap,
  });
}

class _ExploreTile extends StatefulWidget {
  final _ExploreItem item;
  const _ExploreTile({required this.item});

  @override
  State<_ExploreTile> createState() => _ExploreTileState();
}

class _ExploreTileState extends State<_ExploreTile> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final item = widget.item;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) => setState(() => _pressed = false),
      onTap: () {
        HapticFeedback.lightImpact();
        item.onTap();
      },
      child: AnimatedScale(
        scale: _pressed ? 0.95 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: Container(
          height: 96,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: item.gradient,
            ),
            boxShadow: [
              BoxShadow(
                color: item.gradient.last.withValues(alpha: isDark ? 0.25 : 0.35),
                blurRadius: 12,
                offset: const Offset(0, 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              children: [
                Positioned(
                  bottom: -12,
                  right: -10,
                  child: Icon(item.icon, size: 70, color: Colors.white.withValues(alpha: 0.14)),
                ),
                Padding(
                  padding: const EdgeInsets.all(12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(item.icon, color: Colors.white, size: 24),
                      const Spacer(),
                      Text(
                        item.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12.5,
                          height: 1.25,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
