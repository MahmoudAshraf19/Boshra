import 'dart:ui' show ImageFilter;

import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart'; // adjust the path to where app_colors.dart lives

/// Brand constants (things that are "physical objects": parchment, gold, ink).
class PostColors {
  PostColors._();
  static const ink = Color(0xFF3B2A1A);
  static const gold = Color(0xFFDDA15E);
  static const goldDeep = Color(0xFFBC6C25);
  static const parchmentTop = Color(0xFFFBEFD0);
  static const parchmentBottom = Color(0xFFEFD9A3);
  static const border = Color(0xFF8D6E63);
}

/// Light / dark palette of Bushra's Post, built ONLY from the app's [AppColors] so the feature looks like
/// the rest of the app (olive green · cream · golden · terracotta). The paper / ink / bubble are the "physical
/// objects" of the scene; sheet, field, text and primary are the app's own surfaces.
class PostTheme {
  const PostTheme._({
    required this.dark,
    required this.paperTop,
    required this.paperBottom,
    required this.ink,
    required this.line,
    required this.border,
    required this.accent,
    required this.bubble,
    required this.bubbleText,
    required this.sheet,
    required this.field,
    required this.text,
    required this.textSoft,
    required this.divider,
    required this.primary,
    required this.onPrimary,
    required this.primaryDeep,
    required this.error,
    required this.success,
  });

  final bool dark;
  final Color paperTop, paperBottom;

  /// Text on the paper.
  final Color ink;

  /// Ruled lines on the paper.
  final Color line;
  final Color border;

  /// Golden / terracotta accent readable on the surface.
  final Color accent;
  final Color bubble, bubbleText;

  /// Bottom sheets, inset fields, text, dividers – the app's own surfaces.
  final Color sheet, field, text, textSoft, divider;
  final Color primary, onPrimary, primaryDeep;
  final Color error, success;

  Color get inkSoft => ink.withValues(alpha: 0.62);

  static final _light = PostTheme._(
    dark: false,
    paperTop: PostColors.parchmentTop,
    paperBottom: PostColors.parchmentBottom,
    ink: AppColors.lightMainText,
    line: const Color(0x33606C38),
    border: PostColors.border,
    accent: AppColors.lightTerracottaAccent,
    bubble: AppColors.lightSurface.withValues(alpha: 0.96),
    bubbleText: AppColors.lightMainText,
    sheet: AppColors.lightSurface,
    field: AppColors.lightBackground,
    text: AppColors.lightMainText,
    textSoft: AppColors.lightSecondaryText,
    divider: AppColors.lightDivider,
    primary: AppColors.lightPrimary,
    onPrimary: Colors.white,
    primaryDeep: AppColors.lightPrimaryDark,
    error: AppColors.lightError,
    success: AppColors.lightSuccess,
  );

  static final _dark = PostTheme._(
    dark: true,
    paperTop: AppColors.darkElevatedSurface,
    paperBottom: AppColors.darkSurface,
    ink: AppColors.darkMainText,
    line: const Color(0x33A3B56B),
    border: AppColors.darkSecondaryText,
    accent: AppColors.darkGoldenAccent,
    bubble: AppColors.darkElevatedSurface.withValues(alpha: 0.96),
    bubbleText: AppColors.darkMainText,
    sheet: AppColors.darkElevatedSurface,
    field: AppColors.darkSurface,
    text: AppColors.darkMainText,
    textSoft: AppColors.darkSecondaryText,
    divider: AppColors.darkDivider,
    primary: AppColors.darkPrimary,
    onPrimary: AppColors.darkBackground,
    primaryDeep: Color.lerp(AppColors.darkPrimary, AppColors.darkPrimaryDark, 0.4)!,
    error: AppColors.darkError,
    success: AppColors.darkSuccess,
  );

  static PostTheme of(BuildContext context) =>
      Theme.of(context).brightness == Brightness.dark ? _dark : _light;
}

/// A sheet of paper with a soft shadow (follows light / dark).
class PostPaper extends StatelessWidget {
  const PostPaper({
    super.key,
    required this.child,
    this.padding = const EdgeInsetsDirectional.fromSTEB(20, 18, 20, 14),
    this.radius = 20,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final t = PostTheme.of(context);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [t.paperTop, t.paperBottom],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: t.border.withValues(alpha: 0.45)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: t.dark ? 0.45 : 0.28),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// The big golden call-to-action button (dark ink on gold → readable in both themes).
/// The label shrinks to fit instead of being cut off or wrapped, in every language.
class PostGoldButton extends StatefulWidget {
  const PostGoldButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.dense = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;
  final bool dense;

  @override
  State<PostGoldButton> createState() => _PostGoldButtonState();
}

class _PostGoldButtonState extends State<PostGoldButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final w = widget;
    final enabled = w.onPressed != null && !w.loading;
    final active = enabled || w.loading;
    return Semantics(
      button: true,
      enabled: enabled,
      label: w.label,
      excludeSemantics: true,
      child: AnimatedScale(
        scale: _down && enabled ? 0.97 : 1,
        duration: const Duration(milliseconds: 110),
        child: AnimatedOpacity(
          duration: const Duration(milliseconds: 200),
          opacity: active ? 1 : 0.45,
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(30),
              onTap: enabled ? w.onPressed : null,
              onHighlightChanged: (v) => setState(() => _down = v),
              child: Ink(
                height: w.dense ? 48 : 56,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFFEFC27F), AppColors.lightGoldenAccent],
                  ),
                  boxShadow: active
                      ? [
                          BoxShadow(
                            color: PostColors.goldDeep.withValues(alpha: 0.42),
                            blurRadius: 16,
                            offset: const Offset(0, 7),
                          ),
                        ]
                      : null,
                ),
                child: Center(
                  child: w.loading
                      ? const SizedBox(
                          width: 22,
                          height: 22,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.4,
                            color: AppColors.lightPrimaryDark,
                          ),
                        )
                      : Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 18),
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                if (w.icon != null) ...[
                                  Icon(
                                    w.icon,
                                    color: AppColors.lightPrimaryDark,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                ],
                                Text(
                                  w.label,
                                  maxLines: 1,
                                  softWrap: false,
                                  style: TextStyle(
                                    color: AppColors.lightPrimaryDark,
                                    fontSize: w.dense ? 15 : 16.5,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Secondary button for the dark glass panels (Share, Report…). Icon + label always stay on ONE line:
/// when the space is tight the content scales down instead of wrapping ("مشاركة" can never break in two).
class PostGlassButton extends StatelessWidget {
  const PostGlassButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.dense = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool dense;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: Material(
        color: Colors.white.withValues(alpha: 0.12),
        shape: StadiumBorder(
          side: BorderSide(color: Colors.white.withValues(alpha: 0.42)),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onPressed,
          child: SizedBox(
            height: dense ? 48 : 52,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 14),
              child: Center(
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (icon != null) ...[
                        Icon(icon, size: 19, color: Colors.white),
                        const SizedBox(width: 8),
                      ],
                      Text(
                        label,
                        maxLines: 1,
                        softWrap: false,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// A soft speech bubble (white in light mode, warm dark in dark mode).
class PostBubble extends StatelessWidget {
  const PostBubble({super.key, required this.child, this.maxWidth = 210});
  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final t = PostTheme.of(context);
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
        decoration: BoxDecoration(
          color: t.bubble,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
            color: t.border.withValues(alpha: t.dark ? 0.35 : 0.18),
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.18),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: DefaultTextStyle.merge(
          style: TextStyle(
            color: t.bubbleText,
            fontSize: 12.5,
            height: 1.4,
            fontWeight: FontWeight.w700,
          ),
          child: child,
        ),
      ),
    );
  }
}

/// A frosted dark pill / card that keeps white text readable on top of the sky, in both themes.
class PostGlass extends StatelessWidget {
  const PostGlass({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
    this.radius = 20,
    this.opacity = 0.34,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final double opacity;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          padding: padding,
          decoration: BoxDecoration(
            color: Colors.black.withValues(alpha: opacity),
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
          ),
          child: child,
        ),
      ),
    );
  }
}

/// Round frosted icon button for the top bar of the scenes.
class PostGlassIconButton extends StatelessWidget {
  const PostGlassIconButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
  });
  final IconData icon;
  final VoidCallback onPressed;
  final String? tooltip;

  /// Back arrow that points the right way in RTL and LTR.
  static IconData back(BuildContext context) =>
      Directionality.of(context) == TextDirection.rtl
      ? Icons.arrow_forward_ios_rounded
      : Icons.arrow_back_ios_new_rounded;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip ?? MaterialLocalizations.of(context).backButtonTooltip,
      child: Material(
        color: Colors.black.withValues(alpha: 0.30),
        shape: const CircleBorder(
          side: BorderSide(color: Color(0x24FFFFFF)),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onPressed,
          child: SizedBox(
            width: 42,
            height: 42,
            child: Icon(icon, color: Colors.white, size: 19),
          ),
        ),
      ),
    );
  }
}

/// Bottom-sheet frame that follows the app theme (surface colours, handle, rounded top, safe area).
/// It is a real [Material], so switches, list tiles and buttons inside show their ripples
/// (before, the opaque container hid them) and it rises above the keyboard.
class PostSheet extends StatelessWidget {
  const PostSheet({super.key, required this.child, this.scrollable = true});
  final Widget child;
  final bool scrollable;

  @override
  Widget build(BuildContext context) {
    final t = PostTheme.of(context);
    final body = Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(22, 12, 22, 18),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Center(
            child: Container(
              width: 42,
              height: 4,
              margin: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                color: t.textSoft.withValues(alpha: 0.4),
                borderRadius: BorderRadius.circular(2),
              ),
            ),
          ),
          child,
        ],
      ),
    );
    return Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
      child: Material(
        color: t.sheet,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          side: BorderSide(color: t.divider),
        ),
        child: SafeArea(
          top: false,
          child: scrollable ? SingleChildScrollView(child: body) : body,
        ),
      ),
    );
  }
}

/// Inset rounded surface for rows inside a sheet (settings, consent switch). A [Material], so taps ripple.
class PostCard extends StatelessWidget {
  const PostCard({super.key, required this.child, this.radius = 20});
  final Widget child;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final t = PostTheme.of(context);
    return Material(
      color: t.field,
      clipBehavior: Clip.antiAlias,
      borderRadius: BorderRadius.circular(radius),
      child: child,
    );
  }
}

enum PostNoticeTone { error, warn, info }

/// A message that stays readable on ANY sky. (The old one was a 10 % tint over the sky with dark text,
/// which was unreadable in the light theme at night.) The tint is blended on the app's own surface instead.
class PostNotice extends StatelessWidget {
  const PostNotice({
    super.key,
    required this.icon,
    required this.text,
    this.tone = PostNoticeTone.error,
  });
  final IconData icon;
  final String text;
  final PostNoticeTone tone;

  @override
  Widget build(BuildContext context) {
    final t = PostTheme.of(context);
    final c = switch (tone) {
      PostNoticeTone.error => t.error,
      PostNoticeTone.warn => PostColors.goldDeep,
      PostNoticeTone.info => t.textSoft,
    };
    return Semantics(
      liveRegion: true,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: Color.alphaBlend(c.withValues(alpha: t.dark ? 0.22 : 0.12), t.sheet),
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: c.withValues(alpha: 0.55)),
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: c, size: 20),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  color: t.text,
                  fontSize: 13.5,
                  height: 1.45,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small pill on the dark sky (suggestions). One line, ellipsised, tap → onTap.
class PostChip extends StatelessWidget {
  const PostChip({
    super.key,
    required this.label,
    required this.onTap,
    this.icon,
    this.maxWidth = 240,
  });
  final String label;
  final VoidCallback onTap;
  final IconData? icon;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Material(
        color: Colors.black.withValues(alpha: 0.34),
        shape: StadiumBorder(
          side: BorderSide(color: Colors.white.withValues(alpha: 0.22)),
        ),
        child: InkWell(
          customBorder: const StadiumBorder(),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (icon != null) ...[
                  Icon(icon, size: 15, color: PostColors.gold),
                  const SizedBox(width: 6),
                ],
                Flexible(
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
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

/// Pulsing "you have a letter" badge.
class PostBadge extends StatefulWidget {
  const PostBadge({super.key, this.size = 19});
  final double size;

  @override
  State<PostBadge> createState() => _PostBadgeState();
}

class _PostBadgeState extends State<PostBadge>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1300),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final border = PostTheme.of(context).sheet;
    return ScaleTransition(
      scale: Tween<double>(
        begin: 0.92,
        end: 1.12,
      ).animate(CurvedAnimation(parent: _c, curve: Curves.easeInOut)),
      child: Container(
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: const Color(0xFFE53935),
          shape: BoxShape.circle,
          border: Border.all(color: border, width: 2),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFE53935).withValues(alpha: 0.5),
              blurRadius: 8,
            ),
          ],
        ),
        alignment: Alignment.center,
        child: Text(
          '1',
          style: TextStyle(
            color: Colors.white,
            fontSize: widget.size * 0.55,
            fontWeight: FontWeight.w800,
            height: 1,
          ),
        ),
      ),
    );
  }
}
