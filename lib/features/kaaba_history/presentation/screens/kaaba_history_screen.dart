import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../data/kaaba_history_data.dart';
import '../../data/kaaba_i18n.dart';
import '../widgets/kaaba_painter.dart';

/// "History of the Kaaba": a themed, fully localized timeline from Ibrahim ﷺ to 2026.
/// Each stage says whether its picture is an artistic imagination, a historically documented depiction,
/// or a real-photograph era.
class KaabaHistoryScreen extends StatefulWidget {
  const KaabaHistoryScreen({super.key});

  @override
  State<KaabaHistoryScreen> createState() => _KaabaHistoryScreenState();
}

class _KaabaHistoryScreenState extends State<KaabaHistoryScreen> {
  KaabaImageKind? _filter;

  static Color kindColor(KaabaImageKind k, bool dark) => switch (k) {
        KaabaImageKind.imagined => dark ? AppColors.darkGoldenAccent : AppColors.lightTerracottaAccent,
        KaabaImageKind.documented => dark ? const Color(0xFF7FB6C9) : const Color(0xFF2F6F86),
        KaabaImageKind.photographed => dark ? AppColors.darkPrimary : AppColors.lightPrimary,
      };

  static IconData kindIcon(KaabaImageKind k) => switch (k) {
        KaabaImageKind.imagined => Icons.auto_awesome_outlined,
        KaabaImageKind.documented => Icons.history_edu_outlined,
        KaabaImageKind.photographed => Icons.photo_camera_outlined,
      };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cs = theme.colorScheme;
    final dark = theme.brightness == Brightness.dark;
    final bg = dark ? const Color(0xFF1C221A) : theme.scaffoldBackgroundColor;
    final eras = [
      for (final e in KaabaHistoryData.eras)
        if (_filter == null || e.kind == _filter) e,
    ];

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: true,
        foregroundColor: cs.onSurface,
        title: Text(
          KaabaI18n.t(context, 'menu_title'),
          style: TextStyle(color: cs.onSurface, fontWeight: FontWeight.bold, fontSize: 22),
        ),
      ),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(parent: AlwaysScrollableScrollPhysics()),
        slivers: [
          SliverToBoxAdapter(child: _Intro(dark: dark)),
          SliverToBoxAdapter(
            child: _Filters(
              selected: _filter,
              dark: dark,
              onChanged: (k) => setState(() => _filter = k),
            ),
          ),
          SliverPadding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
            sliver: SliverList.builder(
              itemCount: eras.length,
              itemBuilder: (context, i) => _EraTile(
                key: ValueKey('${eras[i].id}-${_filter?.name}'),
                era: eras[i],
                dark: dark,
                first: i == 0,
                last: i == eras.length - 1,
              ),
            ),
          ),
          SliverToBoxAdapter(child: _Footer(dark: dark)),
          const SliverToBoxAdapter(child: SizedBox(height: 32)),
        ],
      ),
    );
  }
}

// ───────────────────────────── shared styling ─────────────────────────────

BoxDecoration _cardDecoration(BuildContext context) {
  final theme = Theme.of(context);
  final cs = theme.colorScheme;
  final dark = theme.brightness == Brightness.dark;
  return BoxDecoration(
    color: dark ? cs.surfaceContainerHighest.withValues(alpha: 0.5) : Colors.white,
    borderRadius: BorderRadius.circular(20),
    border: Border.all(color: dark ? cs.outlineVariant : Colors.black.withValues(alpha: 0.05)),
  );
}

// ───────────────────────────── intro + legend ─────────────────────────────

class _Intro extends StatelessWidget {
  final bool dark;
  const _Intro({required this.dark});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: _cardDecoration(context),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: dark ? cs.primaryContainer : cs.primary.withValues(alpha: 0.1),
              ),
              child: Icon(Icons.mosque_rounded, color: dark ? cs.onPrimaryContainer : cs.primary),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                KaabaI18n.t(context, 'intro'),
                style: TextStyle(color: cs.onSurface, fontSize: 14, height: 1.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Filters extends StatelessWidget {
  final KaabaImageKind? selected;
  final bool dark;
  final ValueChanged<KaabaImageKind?> onChanged;
  const _Filters({required this.selected, required this.dark, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    Widget chip({required String label, required bool on, required VoidCallback tap, Color? color, IconData? icon}) {
      final c = color ?? cs.primary;
      return Padding(
        padding: const EdgeInsetsDirectional.only(end: 8),
        child: ChoiceChip(
          selected: on,
          showCheckmark: false,
          onSelected: (_) => tap(),
          avatar: icon == null ? null : Icon(icon, size: 16, color: on ? c : cs.onSurfaceVariant),
          label: Text(label),
          labelStyle: TextStyle(
            fontSize: 12.5,
            fontWeight: on ? FontWeight.w700 : FontWeight.w500,
            color: on ? c : cs.onSurfaceVariant,
          ),
          selectedColor: c.withValues(alpha: dark ? 0.22 : 0.14),
          backgroundColor: Colors.transparent,
          side: BorderSide(color: on ? c : cs.onSurfaceVariant.withValues(alpha: 0.25)),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
      );
    }

    return SizedBox(
      height: 46,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        children: [
          chip(
            label: KaabaI18n.t(context, 'filter_all'),
            on: selected == null,
            tap: () => onChanged(null),
          ),
          for (final k in KaabaImageKind.values)
            chip(
              label: KaabaI18n.kindLabel(context, k),
              on: selected == k,
              tap: () => onChanged(selected == k ? null : k),
              color: _KaabaHistoryScreenState.kindColor(k, dark),
              icon: _KaabaHistoryScreenState.kindIcon(k),
            ),
        ],
      ),
    );
  }
}

// ───────────────────────────── timeline tile ─────────────────────────────

class _EraTile extends StatelessWidget {
  final KaabaEra era;
  final bool dark;
  final bool first;
  final bool last;
  const _EraTile({super.key, required this.era, required this.dark, required this.first, required this.last});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final color = _KaabaHistoryScreenState.kindColor(era.kind, dark);
    final lineColor = cs.onSurfaceVariant.withValues(alpha: 0.22);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 380),
      curve: Curves.easeOutCubic,
      builder: (context, v, child) => Opacity(
        opacity: v,
        child: Transform.translate(offset: Offset(0, 22 * (1 - v)), child: child),
      ),
      child: Stack(
        children: [
          // rail
          if (!(first && last))
            PositionedDirectional(
              start: 13,
              top: first ? 28 : 0,
              bottom: last ? null : 0,
              height: last ? 28 : null,
              width: 2,
              child: ColoredBox(color: lineColor),
            ),
          // dot
          PositionedDirectional(
            start: 6,
            top: 20,
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Theme.of(context).scaffoldBackgroundColor,
                border: Border.all(color: color, width: 3),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 36, bottom: 18),
            child: _EraCard(era: era, dark: dark, color: color),
          ),
        ],
      ),
    );
  }
}

class _EraCard extends StatelessWidget {
  final KaabaEra era;
  final bool dark;
  final Color color;
  const _EraCard({required this.era, required this.dark, required this.color});

  void _openViewer(BuildContext context) {
    showDialog<void>(
      context: context,
      barrierColor: Colors.black.withValues(alpha: 0.85),
      builder: (ctx) => Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.all(12),
        child: Stack(
          alignment: Alignment.center,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(18),
              child: InteractiveViewer(
                minScale: 1,
                maxScale: 4,
                child: AspectRatio(aspectRatio: 16 / 10, child: _EraArt(era: era, dark: dark)),
              ),
            ),
            PositionedDirectional(
              top: 6,
              end: 6,
              child: IconButton.filledTonal(
                tooltip: MaterialLocalizations.of(ctx).closeButtonTooltip,
                icon: const Icon(Icons.close_rounded),
                onPressed: () => Navigator.of(ctx).pop(),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final changes = KaabaI18n.changes(context, era);

    return Container(
      decoration: _cardDecoration(context),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // picture
          GestureDetector(
            onTap: () => _openViewer(context),
            child: AspectRatio(
              aspectRatio: 16 / 10,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  _EraArt(era: era, dark: dark),
                  PositionedDirectional(
                    top: 10,
                    start: 10,
                    child: _Badge(
                      icon: _KaabaHistoryScreenState.kindIcon(era.kind),
                      text: KaabaI18n.kindLabel(context, era.kind),
                      color: color,
                    ),
                  ),
                  PositionedDirectional(
                    top: 10,
                    end: 8,
                    child: Icon(Icons.zoom_out_map_rounded, size: 18, color: Colors.white.withValues(alpha: 0.85)),
                  ),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 14, 16, 16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  KaabaI18n.date(context, era),
                  style: TextStyle(color: color, fontSize: 12.5, fontWeight: FontWeight.w700, height: 1.5),
                ),
                const SizedBox(height: 4),
                Text(
                  KaabaI18n.title(context, era),
                  style: TextStyle(color: cs.onSurface, fontSize: 19, fontWeight: FontWeight.w800, height: 1.35),
                ),
                const SizedBox(height: 10),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.handyman_outlined, size: 16, color: cs.onSurfaceVariant),
                    const SizedBox(width: 6),
                    Expanded(
                      child: Text.rich(
                        TextSpan(children: [
                          TextSpan(
                            text: '${KaabaI18n.t(context, 'who')}  ',
                            style: TextStyle(color: cs.onSurfaceVariant, fontWeight: FontWeight.w700),
                          ),
                          TextSpan(text: KaabaI18n.who(context, era), style: TextStyle(color: cs.onSurface)),
                        ]),
                        style: const TextStyle(fontSize: 13.5, height: 1.5),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  KaabaI18n.body(context, era),
                  style: TextStyle(color: cs.onSurface, fontSize: 14.5, height: 1.75),
                ),
                const SizedBox(height: 14),
                Text(
                  KaabaI18n.t(context, 'changes'),
                  style: TextStyle(color: cs.onSurface, fontSize: 14, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                for (final c in changes)
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(top: 3),
                          child: Icon(Icons.check_circle_rounded, size: 15, color: color),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(c, style: TextStyle(color: cs.onSurface, fontSize: 13.5, height: 1.55)),
                        ),
                      ],
                    ),
                  ),
                const SizedBox(height: 14),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: color.withValues(alpha: dark ? 0.12 : 0.09),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Icon(Icons.info_outline_rounded, size: 16, color: color),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          KaabaI18n.kindNote(context, era.kind),
                          style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12, height: 1.6),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;
  const _Badge({required this.icon, required this.text, required this.color});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 5),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withValues(alpha: 0.9)),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 5),
          Text(text, style: const TextStyle(color: Colors.white, fontSize: 11.5, fontWeight: FontWeight.w700)),
        ],
      ),
    );
  }
}

/// The picture of an era: a bundled real photo when it exists, otherwise the vector illustration.
class _EraArt extends StatelessWidget {
  final KaabaEra era;
  final bool dark;
  const _EraArt({required this.era, required this.dark});

  @override
  Widget build(BuildContext context) {
    Widget illustration() => Stack(
          fit: StackFit.expand,
          children: [
            CustomPaint(painter: KaabaPainter(scene: era.scene, kind: era.kind, dark: dark)),
            PositionedDirectional(
              bottom: 8,
              start: 10,
              child: Text(
                KaabaI18n.t(context, 'illustration'),
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.85),
                  fontSize: 10.5,
                  fontWeight: FontWeight.w600,
                  shadows: const [Shadow(blurRadius: 4, color: Colors.black87)],
                ),
              ),
            ),
          ],
        );

    final asset = era.asset;
    if (asset == null) return illustration();
    final real = era.kind == KaabaImageKind.photographed;
    return Image.asset(
      asset,
      fit: BoxFit.cover,
      // frameBuilder runs only when the file really loaded; otherwise errorBuilder shows the illustration.
      frameBuilder: (ctx, child, frame, sync) => Stack(
        fit: StackFit.expand,
        children: [
          child,
          PositionedDirectional(
            start: 0,
            end: 0,
            bottom: 0,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              color: (real ? Colors.black : const Color(0xFFB3261E)).withValues(alpha: 0.78),
              child: Row(
                children: [
                  Icon(real ? Icons.photo_camera_outlined : Icons.warning_amber_rounded, size: 14, color: Colors.white),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      KaabaI18n.t(ctx, real ? 'cap_photo' : 'cap_imagined'),
                      style: const TextStyle(color: Colors.white, fontSize: 11, fontWeight: FontWeight.w700),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      errorBuilder: (_, __, ___) => illustration(),
    );
  }
}

// ───────────────────────────── footer ─────────────────────────────

class _Footer extends StatelessWidget {
  final bool dark;
  const _Footer({required this.dark});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 6, 20, 0),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: _cardDecoration(context),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(Icons.menu_book_outlined, size: 18, color: cs.primary),
                const SizedBox(width: 8),
                Text(
                  KaabaI18n.t(context, 'sources_title'),
                  style: TextStyle(color: cs.onSurface, fontWeight: FontWeight.w800, fontSize: 14.5),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              KaabaI18n.t(context, 'sources_body'),
              style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12.5, height: 1.7),
            ),
            const SizedBox(height: 8),
            Text(
              KaabaI18n.t(context, 'disclaimer'),
              style: TextStyle(color: cs.onSurfaceVariant, fontSize: 12, height: 1.7, fontStyle: FontStyle.italic),
            ),
          ],
        ),
      ),
    );
  }
}
