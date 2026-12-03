import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import 'post_theme.dart';

/// Compatibility aliases for the earlier names used around the app.
class PostColors {
  PostColors._();
  static const gold = PostPalette.gold;
  static const goldDeep = PostPalette.goldDeep;
}

// ═════════════════════════════════════════════════════════════════ surfaces
/// A sheet of paper (parchment in light mode, aged dim paper in dark mode) with a soft shadow.
class PostPaper extends StatelessWidget {
  const PostPaper({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.fromLTRB(20, 18, 20, 14),
    this.radius = 18,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final c = PostPalette.of(context);
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [c.paperTop, c.paperBottom],
        ),
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: c.paperBorder),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: c.dark ? 0.45 : 0.18),
            blurRadius: 24,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: child,
    );
  }
}

/// An app-style card (follows light / dark).
class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(18),
    this.radius = 22,
    this.color,
    this.onTap,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? color;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final c = PostPalette.of(context);
    final box = Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color ?? c.card,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: c.divider),
        boxShadow: c.dark
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.06),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
      ),
      child: child,
    );
    if (onTap == null) return box;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(radius),
        onTap: onTap,
        child: box,
      ),
    );
  }
}

/// A bottom sheet body: drag handle + rounded top + the app surface.
class PostSheet extends StatelessWidget {
  const PostSheet({super.key, required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final c = PostPalette.of(context);
    return Container(
      decoration: BoxDecoration(
        color: c.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
        border: Border(top: BorderSide(color: c.divider)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 42,
                height: 4,
                decoration: BoxDecoration(
                  color: c.muted.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              const SizedBox(height: 14),
              Flexible(child: child),
            ],
          ),
        ),
      ),
    );
  }
}

/// A tinted round icon.
class PostIconCircle extends StatelessWidget {
  const PostIconCircle({
    super.key,
    required this.icon,
    this.size = 38,
    this.color,
  });
  final IconData icon;
  final double size;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final c = PostPalette.of(context);
    final col = color ?? c.accent;
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: col.withValues(alpha: 0.16),
        shape: BoxShape.circle,
      ),
      child: Icon(icon, size: size * 0.52, color: col),
    );
  }
}

// ═════════════════════════════════════════════════════════════════ buttons
/// The golden call-to-action: springs under the finger, haptic tick, spinner while busy.
/// [mirrorIcon] flips the icon in right-to-left layouts (e.g. the "send" arrow).
class PostGoldButton extends StatefulWidget {
  const PostGoldButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.icon,
    this.loading = false,
    this.dense = false,
    this.mirrorIcon = false,
  });
  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final bool loading;
  final bool dense;
  final bool mirrorIcon;

  @override
  State<PostGoldButton> createState() => _PostGoldButtonState();
}

class _PostGoldButtonState extends State<PostGoldButton> {
  bool _down = false;

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onPressed != null && !widget.loading;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final h = widget.dense ? 48.0 : 58.0;
    return Semantics(
      button: true,
      enabled: enabled,
      label: widget.label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: enabled ? (_) => setState(() => _down = true) : null,
        onTapCancel: () => setState(() => _down = false),
        onTapUp: (_) => setState(() => _down = false),
        onTap: enabled
            ? () {
                HapticFeedback.selectionClick();
                widget.onPressed!();
              }
            : null,
        child: AnimatedScale(
          scale: _down ? 0.97 : 1,
          duration: const Duration(milliseconds: 110),
          curve: Curves.easeOut,
          child: AnimatedOpacity(
            duration: const Duration(milliseconds: 200),
            opacity: enabled || widget.loading ? 1 : 0.5,
            child: Container(
              height: h,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(h / 2),
                gradient: const LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [PostPalette.goldLight, PostPalette.goldDeep],
                ),
                boxShadow: [
                  BoxShadow(
                    color: PostPalette.goldDeep.withValues(
                      alpha: _down ? 0.25 : 0.42,
                    ),
                    blurRadius: _down ? 8 : 18,
                    offset: Offset(0, _down ? 3 : 8),
                  ),
                ],
              ),
              alignment: Alignment.center,
              child: widget.loading
                  ? const SizedBox(
                      width: 22,
                      height: 22,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.4,
                        color: Colors.white,
                      ),
                    )
                  : Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        if (widget.icon != null) ...[
                          Transform.flip(
                            flipX: widget.mirrorIcon && rtl,
                            child: Icon(
                              widget.icon,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 9),
                        ],
                        Flexible(
                          child: Text(
                            widget.label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: widget.dense ? 15 : 16.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

// ═════════════════════════════════════════════════════════════════ bubble / badge
/// A speech bubble (light: white · dark: elevated surface).
class PostBubble extends StatelessWidget {
  const PostBubble({super.key, required this.child, this.maxWidth = 210});
  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    final c = PostPalette.of(context);
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: maxWidth),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
        decoration: BoxDecoration(
          color: c.dark
              ? const Color(0xFF2A3326)
              : Colors.white.withValues(alpha: 0.97),
          borderRadius: BorderRadius.circular(18),
          border: c.dark
              ? Border.all(color: Colors.white.withValues(alpha: 0.10))
              : null,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: c.dark ? 0.35 : 0.16),
              blurRadius: 12,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: DefaultTextStyle.merge(
          style: TextStyle(
            color: c.dark ? const Color(0xFFF1EBDD) : const Color(0xFF3B2A1A),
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
          border: Border.all(color: Colors.white, width: 2),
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

// ═════════════════════════════════════════════════════════════════ motion
/// Fade + gentle rise when first shown. [delay] staggers a column of cards.
class PostEntrance extends StatefulWidget {
  const PostEntrance({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.dy = 18,
  });
  final Widget child;
  final Duration delay;
  final double dy;

  @override
  State<PostEntrance> createState() => _PostEntranceState();
}

class _PostEntranceState extends State<PostEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 560),
  );
  late final Animation<double> _a = CurvedAnimation(
    parent: _c,
    curve: Curves.easeOutCubic,
  );

  @override
  void initState() {
    super.initState();
    Future.delayed(widget.delay, () {
      if (mounted) _c.forward();
    });
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _a,
      builder: (_, child) => Opacity(
        opacity: _a.value,
        child: Transform.translate(
          offset: Offset(0, (1 - _a.value) * widget.dy),
          child: child,
        ),
      ),
      child: widget.child,
    );
  }
}

// ═════════════════════════════════════════════════════════════════ counter ring
/// Characters used, as a thin ring (turns red near the limit; shows what is left when it is getting close).
class PostCharRing extends StatelessWidget {
  const PostCharRing({
    super.key,
    required this.used,
    required this.max,
    this.size = 34,
  });
  final int used;
  final int max;
  final double size;

  @override
  Widget build(BuildContext context) {
    final c = PostPalette.of(context);
    final f = (used / max).clamp(0.0, 1.0).toDouble();
    final over = used > max;
    final near = f > 0.9;
    final color = over
        ? c.danger
        : (near ? const Color(0xFFE6A23C) : PostPalette.gold);
    final left = max - used;
    return SizedBox(
      width: size,
      height: size,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: f),
        duration: const Duration(milliseconds: 220),
        builder: (_, v, __) => CustomPaint(
          painter: _RingPainter(
            progress: v,
            color: color,
            track: c.muted.withValues(alpha: 0.18),
          ),
          child: Center(
            child: f > 0.8
                ? Text(
                    '$left',
                    style: TextStyle(
                      fontSize: size * 0.34,
                      fontWeight: FontWeight.w800,
                      color: over ? c.danger : c.muted,
                    ),
                    textDirection: TextDirection.ltr,
                  )
                : null,
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.progress,
    required this.color,
    required this.track,
  });
  final double progress;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size s) {
    final r = Rect.fromLTWH(2.5, 2.5, s.width - 5, s.height - 5);
    final base = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(r, 0, math.pi * 2, false, base..color = track);
    if (progress > 0)
      canvas.drawArc(
        r,
        -math.pi / 2,
        math.pi * 2 * progress,
        false,
        base..color = color,
      );
  }

  @override
  bool shouldRepaint(covariant _RingPainter old) =>
      old.progress != progress || old.color != color || old.track != track;
}

// ═════════════════════════════════════════════════════════════════ stepper
enum PostStepState { normal, waiting, failed }

/// Where the letter is: Sent → On the way → Delivered → Read. Direction-aware, animated.
class PostStepper extends StatelessWidget {
  const PostStepper({
    super.key,
    required this.labels,
    required this.icons,
    required this.current,
    this.state = PostStepState.normal,
  });
  final List<String> labels;
  final List<IconData> icons;

  /// Index of the step the letter is at (0‥n-1).
  final int current;
  final PostStepState state;

  @override
  Widget build(BuildContext context) {
    final c = PostPalette.of(context);
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final n = labels.length;
    return LayoutBuilder(
      builder: (context, box) {
        final w = box.maxWidth;
        const d = 34.0; // circle
        double cx(int i) {
          final x = (i + 0.5) * w / n;
          return rtl ? w - x : x;
        }

        final x0 = cx(0), xN = cx(n - 1), xC = cx(current);
        final left = math.min(x0, xN), right = math.max(x0, xN);
        final doneColor = state == PostStepState.failed
            ? c.danger
            : PostPalette.gold;
        final progLeft = math.min(x0, xC), progRight = math.max(x0, xC);
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              height: d + 8,
              child: TweenAnimationBuilder<double>(
                tween: Tween(begin: 0, end: 1),
                duration: const Duration(milliseconds: 700),
                curve: Curves.easeOutCubic,
                builder: (_, t, __) => Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // track
                    Positioned(
                      left: left,
                      width: right - left,
                      top: (d + 8) / 2 - 1.5,
                      height: 3,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          color: c.muted.withValues(alpha: 0.22),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    // progress
                    Positioned(
                      left: progLeft,
                      width: (progRight - progLeft) * t,
                      top: (d + 8) / 2 - 1.5,
                      height: 3,
                      child: DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              doneColor.withValues(alpha: 0.7),
                              doneColor,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(2),
                        ),
                      ),
                    ),
                    for (var i = 0; i < n; i++)
                      Positioned(
                        left: cx(i) - d / 2,
                        top: 4,
                        width: d,
                        height: d,
                        child: _Dot(
                          icon: icons[i],
                          done: i < current,
                          isCurrent: i == current,
                          state: state,
                          c: c,
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                for (var i = 0; i < n; i++)
                  Expanded(
                    child: Text(
                      labels[i],
                      textAlign: TextAlign.center,
                      maxLines: 2,
                      style: TextStyle(
                        fontSize: 11.5,
                        height: 1.25,
                        fontWeight: i == current
                            ? FontWeight.w800
                            : FontWeight.w600,
                        color: i <= current
                            ? c.onSurface
                            : c.muted.withValues(alpha: 0.75),
                      ),
                    ),
                  ),
              ],
            ),
          ],
        );
      },
    );
  }
}

class _Dot extends StatefulWidget {
  const _Dot({
    required this.icon,
    required this.done,
    required this.isCurrent,
    required this.state,
    required this.c,
  });
  final IconData icon;
  final bool done;
  final bool isCurrent;
  final PostStepState state;
  final PostPalette c;

  @override
  State<_Dot> createState() => _DotState();
}

class _DotState extends State<_Dot> with SingleTickerProviderStateMixin {
  late final AnimationController _pulse = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1400),
  )..repeat(reverse: true);

  @override
  void dispose() {
    _pulse.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final c = widget.c;
    final failed = widget.state == PostStepState.failed && widget.isCurrent;
    final fill = widget.done
        ? PostPalette.gold
        : (failed
              ? c.danger
              : (widget.isCurrent ? PostPalette.goldDeep : Colors.transparent));
    final solid = widget.done || widget.isCurrent;
    final icon = widget.done
        ? Icons.check_rounded
        : (failed ? Icons.close_rounded : widget.icon);
    return AnimatedBuilder(
      animation: _pulse,
      builder: (_, __) {
        final glow = widget.isCurrent && !failed ? 0.35 * _pulse.value : 0.0;
        return Container(
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: solid ? fill : c.card,
            border: Border.all(
              color: solid ? fill : c.muted.withValues(alpha: 0.35),
              width: 2,
            ),
            boxShadow: glow > 0
                ? [
                    BoxShadow(
                      color: PostPalette.gold.withValues(alpha: glow),
                      blurRadius: 14,
                      spreadRadius: 3,
                    ),
                  ]
                : null,
          ),
          child: Icon(
            icon,
            size: 17,
            color: solid ? Colors.white : c.muted.withValues(alpha: 0.6),
          ),
        );
      },
    );
  }
}

// ═════════════════════════════════════════════════════════════════ glass button
/// A round translucent button that sits on top of an illustration (hero / scene).
class PostGlassButton extends StatelessWidget {
  const PostGlassButton({
    super.key,
    required this.icon,
    required this.onTap,
    this.mirror = false,
    this.tooltip,
  });
  final IconData icon;
  final VoidCallback onTap;

  /// Flip the icon in right-to-left layouts (e.g. the back arrow).
  final bool mirror;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Tooltip(
      message: tooltip ?? '',
      child: Material(
        color: Colors.black.withValues(alpha: 0.30),
        shape: const CircleBorder(side: BorderSide(color: Color(0x33FFFFFF))),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: onTap,
          child: SizedBox(
            width: 42,
            height: 42,
            child: Transform.flip(
              flipX: mirror && rtl,
              child: Icon(icon, color: Colors.white, size: 22),
            ),
          ),
        ),
      ),
    );
  }
}
