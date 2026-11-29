import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../l10n/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';

import '../../../qibla/presentation/screens/qibla_screen.dart';
import '../../../mosque/data/mosque_strings.dart';
import '../../../mosque/presentation/screens/nearest_mosque_screen.dart';
import '../../../tasbih/presentation/screens/tasbih_screen.dart';
import '../../../zakat/presentation/screens/zakat_screen.dart';
import '../../../hifz/presentation/screens/hifz_home_screen.dart';
import '../../../gratitude/presentation/screens/gratitude_screen.dart';
import '../../../astro/presentation/screens/moon_screen.dart';
import '../../../quran/data/quran_i18n.dart';
import '../../../post/data/post_store.dart';
import '../../../post/data/post_strings.dart';
import '../../../post/presentation/post_quick_icon.dart';
import '../../../post/presentation/post_screen.dart';

/// Quick access: a 2 x 4 grid of the everyday tools.
/// Order: Qibla, Nearest mosque, Tasbih, Zakat / Hifz, Gratitude, Ongoing charity, Moon.
/// Quran, Azkar and Radio are intentionally NOT here: they are already tabs in the bottom nav.
/// Explore content (Journey, Campaigns, Ibtada, games) lives in [DiscoverSection].
class QuickAccessCard extends StatelessWidget {
  /// Kept so existing call sites keep compiling; the grid doesn't switch tabs any more.
  final Function(int)? onTabChange;

  const QuickAccessCard({super.key, this.onTabChange});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final textColor = Theme.of(context).textTheme.bodyMedium?.color;

    void open(Widget screen) =>
        Navigator.push(context, MaterialPageRoute(builder: (_) => screen));

    final items = <_QuickItem>[
      _QuickItem(
        title: l10n.qibla,
        icon: Icons.explore_rounded,
        gradient: const [Color(0xFF1F6F5C), Color(0xFF2FA084)],
        onTap: () => open(const QiblaScreen()),
      ),
      _QuickItem(
        title: MosqueStrings.of(Localizations.localeOf(context).languageCode).title,
        icon: Icons.mosque_rounded,
        gradient: const [Color(0xFF6B3E7E), Color(0xFF9C6BB0)],
        onTap: () => open(const NearestMosqueScreen()),
      ),
      _QuickItem(
        title: l10n.smartTasbeehFeatureTitle,
        icon: Icons.blur_circular_rounded,
        gradient: const [Color(0xFF2E5B70), Color(0xFF4B869B)],
        onTap: () => open(const TasbihScreen()),
      ),
      _QuickItem(
        title: context.qt('حاسبة الزكاة', 'Zakat'),
        icon: Icons.calculate_rounded,
        gradient: [
          AppColors.lightGoldenAccent,
          Color.lerp(AppColors.lightGoldenAccent, Colors.orange, 0.45)!,
        ],
        onTap: () => open(const ZakatScreen()),
      ),
      _QuickItem(
        title: context.qt('حفظ القرآن', 'Memorise'),
        icon: Icons.psychology_rounded,
        gradient: [
          AppColors.lightPrimary,
          Color.lerp(AppColors.lightPrimary, Colors.black, 0.25)!,
        ],
        onTap: () => open(const HifzHomeScreen()),
      ),
      _QuickItem(
        title: context.qt('شكرًا لله', 'Gratitude'),
        icon: Icons.favorite_rounded,
        gradient: const [Color(0xFF7A2E2E), Color(0xFFB5533C)],
        onTap: () => open(const GratitudeScreen()),
      ),
      // Bushra's Post replaces the Charity tile here (Sadaqa Jariya is still reachable from "More").
      _QuickItem(
        title: PostStrings.of(context).t('quick', name: PostStore.instance.birdName),
        titleOf: () => PostStrings.of(context).t('quick', name: PostStore.instance.birdName),
        icon: Icons.mail_rounded,
        gradient: const [Color(0xFF2F5D9B), Color(0xFF6FA8DC)],
        iconWidget: const PostQuickIcon(),
        badge: const PostQuickBadge(),
        listenable: PostStore.instance,
        onTap: () => open(const PostScreen()),
      ),
      _QuickItem(
        title: context.qt('هلال الشهر', 'The Moon'),
        icon: Icons.nightlight_round,
        gradient: const [Color(0xFF4A3F8F), Color(0xFF7B6FD0)],
        onTap: () => open(const MoonScreen()),
      ),
    ];

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: BoxDecoration(
                    color: AppColors.lightGoldenAccent.withValues(alpha: 0.18),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Icon(Icons.bolt_rounded, color: AppColors.lightGoldenAccent, size: 18),
                ),
                const SizedBox(width: 10),
                Text(
                  l10n.quickAccess,
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w800, color: textColor),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsetsDirectional.symmetric(horizontal: 16),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: EdgeInsets.zero,
              itemCount: items.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                mainAxisSpacing: 12,
                crossAxisSpacing: 6,
                mainAxisExtent: 104,
              ),
              itemBuilder: (_, i) => _QuickTile(item: items[i]),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuickItem {
  final String title;
  final IconData icon;
  final List<Color> gradient;
  final VoidCallback onTap;

  /// Optional custom content for the gradient square (Bushra's Post bird), a corner badge, and a
  /// listenable that makes the tile rebuild (title, badge).
  final Widget? iconWidget;
  final Widget? badge;
  final Listenable? listenable;
  final String Function()? titleOf;

  const _QuickItem({
    required this.title,
    required this.icon,
    required this.gradient,
    required this.onTap,
    this.iconWidget,
    this.badge,
    this.listenable,
    this.titleOf,
  });
}

class _QuickTile extends StatefulWidget {
  final _QuickItem item;
  const _QuickTile({required this.item});

  @override
  State<_QuickTile> createState() => _QuickTileState();
}

class _QuickTileState extends State<_QuickTile> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final l = widget.item.listenable;
    if (l == null) return _tile(context);
    return ListenableBuilder(listenable: l, builder: (context, _) => _tile(context));
  }

  Widget _tile(BuildContext context) {
    final item = widget.item;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final labelColor = Theme.of(context).textTheme.bodyMedium?.color;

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
        scale: _pressed ? 0.94 : 1,
        duration: const Duration(milliseconds: 120),
        curve: Curves.easeOut,
        child: Column(
          children: [
            Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: item.gradient,
                ),
                boxShadow: [
                  BoxShadow(
                    color: item.gradient.last.withValues(alpha: isDark ? 0.25 : 0.35),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.center,
                children: [
                  item.iconWidget ?? Icon(item.icon, color: Colors.white, size: 28),
                  if (item.badge != null) item.badge!,
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              item.titleOf?.call() ?? item.title,
              maxLines: 2,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                height: 1.25,
                fontWeight: FontWeight.w700,
                color: labelColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
