import 'dart:async';
import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../../sadaqa/presentation/screens/sadaqa_jariya_screen.dart';
import '../data/post_store.dart';
import '../data/post_strings.dart';
import 'post_art.dart';
import 'post_bird.dart';
import 'post_theme.dart';
import 'post_widgets.dart';

/// Reading a letter a stranger sent: Bushra lands with a scroll, it unrolls, the text is written onto the
/// paper; then Share · Done (· Report). Light / dark aware; the text keeps ITS OWN direction.
class PostLetterScreen extends StatefulWidget {
  const PostLetterScreen({super.key});

  @override
  State<PostLetterScreen> createState() => _PostLetterScreenState();
}

class _PostLetterScreenState extends State<PostLetterScreen>
    with SingleTickerProviderStateMixin {
  static const _total = 6.0;
  final PostStore store = PostStore.instance;
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 6),
  )..forward();
  PostPaperLayout? _layout;
  Size? _layoutFor;
  bool? _layoutDark;
  late final String _text;
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final i = store.inbox;
    _text = i?.text ?? '';
    HapticFeedback.lightImpact();
    if (i == null) {
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => mounted ? Navigator.of(context).maybePop() : null,
      );
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _done() async {
    if (_busy) return;
    setState(() => _busy = true);
    await store.markRead();
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _share(PostStrings s) async {
    try {
      final code = await SadaqaJariyaScreen.inviteCode();
      await Share.share(
        '“$_text”\n\n— ${s.t('letter_from', name: store.birdName)}\n${SadaqaJariyaScreen.link(code)}',
      );
    } catch (_) {}
  }

  Future<void> _report(PostStrings s) async {
    final c = PostPalette.of(context);
    final reasons = <String, (String, IconData)>{
      'inappropriate': (
        s.t('r_inappropriate'),
        Icons.sentiment_very_dissatisfied_rounded,
      ),
      'contact': (s.t('r_contact'), Icons.alternate_email_rounded),
      'name': (s.t('r_name'), Icons.badge_outlined),
      'spam': (s.t('r_spam'), Icons.mark_email_read_outlined),
      'other': (s.t('r_other'), Icons.more_horiz_rounded),
    };
    final pick = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => PostSheet(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              s.t('report_q'),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w900,
                color: c.onSurface,
              ),
            ),
            const SizedBox(height: 10),
            for (final e in reasons.entries)
              ListTile(
                leading: PostIconCircle(
                  icon: e.value.$2,
                  size: 36,
                  color: c.accent,
                ),
                title: Text(
                  e.value.$1,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    color: c.onSurface,
                  ),
                ),
                onTap: () => Navigator.pop(ctx, e.key),
              ),
          ],
        ),
      ),
    );
    if (pick == null || !mounted) return;
    final nav = Navigator.of(context);
    final msg = ScaffoldMessenger.of(context);
    await store.report(pick);
    msg.showSnackBar(SnackBar(content: Text(s.t('reported_thanks'))));
    nav.pop();
  }

  @override
  Widget build(BuildContext context) {
    final s = PostStrings.of(context);
    final c = PostPalette.of(context);
    final sky = PostSky.forTheme(DateTime.now(), c.dark);
    final textRtl =
        PostText.of(_text, Directionality.of(context)) == TextDirection.rtl;
    return MediaQuery.withClampedTextScaling(
      minScaleFactor: 0.9,
      maxScaleFactor: 1.2,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: LayoutBuilder(
          builder: (context, box) {
            final size = box.biggest;
            if (_layout == null ||
                _layoutFor != size ||
                _layoutDark != c.dark) {
              _layout = PostPaperLayout.compute(
                text: _text,
                rtl: textRtl,
                width: size.width * 0.86,
                maxHeight: size.height * 0.46,
                ink: c.ink,
              );
              _layoutFor = size;
              _layoutDark = c.dark;
            }
            return AnimatedBuilder(
              animation: _c,
              builder: (_, __) =>
                  _scene(context, size, s, c, sky, _c.value * _total),
            );
          },
        ),
      ),
    );
  }

  Widget _scene(
    BuildContext context,
    Size size,
    PostStrings s,
    PostPalette c,
    PostSky sky,
    double T,
  ) {
    final W = size.width, H = size.height;
    final layout = _layout!;
    final B = math.min(W * 0.30, H * 0.17);
    final paperW = layout.size.width, paperH = layout.size.height;
    final paperLeft = (W - paperW) / 2;
    final paperTop = H * 0.15;

    final arrive = easeOut(seg(T, 0, 1.4)); // bird + scroll fly in from above
    final unroll = seg(T, 1.5, 2.7);
    final reveal = Curves.easeInOutSine.transform(seg(T, 2.5, 5.0));
    final roll = 1 - ease(unroll);

    // scroll: from the bird's belly (while rolled) → expands into the paper at its place
    final hover = Offset(W / 2 - B / 2, H * 0.55);
    final birdTop = Offset.lerp(
      Offset(W * 0.55, -B * 1.2),
      hover,
      arrive,
    )!.translate(0, math.sin(T * 3) * 0.02 * B);
    final holdCenter = birdTop + Offset(B * 0.52, B * 0.79);
    final paperCenter = Offset(paperLeft + paperW / 2, paperTop + paperH / 2);
    final k = ease(seg(T, 1.4, 2.2));
    final scrollCenter = Offset.lerp(holdCenter, paperCenter, k)!;
    final rolledScale = (0.60 * B) / (paperW * 0.94);
    final scale = lerpDouble(rolledScale, 1, k)!;

    final bird = Positioned(
      left: birdTop.dx,
      top: birdTop.dy,
      width: B,
      height: B,
      child: CustomPaint(
        painter: PostBirdPainter(
          PostBirdPose(
            flap: 0.5 + 0.5 * math.sin(T * 14) * (1 - seg(T, 1.0, 1.6)),
            perched: false,
            eyes: T > 2.4 ? PostEyes.happy : PostEyes.open,
            tilt: -0.06 * (1 - seg(T, 0.9, 1.5)),
          ),
        ),
      ),
    );
    final paper = Positioned(
      left: scrollCenter.dx - paperW / 2,
      top: scrollCenter.dy - paperH / 2,
      width: paperW,
      height: paperH,
      child: Transform.scale(
        scale: scale,
        child: CustomPaint(
          painter: PostPaperPainter(
            layout: layout,
            reveal: reveal,
            roll: roll,
            dark: c.dark,
          ),
        ),
      ),
    );

    final actionsK = easeOut(seg(T, 4.6, 5.4));
    final mq = MediaQuery.of(context);

    return Stack(
      fit: StackFit.expand,
      children: [
        CustomPaint(
          painter: PostCityPainter(sky: sky, scroll: T * 14, time: T, ledge: 0),
        ),
        Positioned.fill(
          child: DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.32),
                  Colors.transparent,
                  Colors.black.withValues(alpha: 0.45),
                ],
                stops: const [0, 0.45, 1],
              ),
            ),
          ),
        ),
        bird,
        paper,
        // top bar
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            bottom: false,
            child: Padding(
              padding: const EdgeInsetsDirectional.fromSTEB(10, 6, 16, 0),
              child: Row(
                children: [
                  PostGlassButton(
                    icon: Icons.arrow_back_rounded,
                    mirror: true,
                    tooltip: MaterialLocalizations.of(context)
                        .backButtonTooltip,
                    onTap: () => Navigator.of(context).maybePop(),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Opacity(
                      opacity: easeOut(seg(T, 0.8, 1.6)),
                      child: Text(
                        s.t('letter_title'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.w900,
                          shadows: [
                            Shadow(color: Colors.black54, blurRadius: 10),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        // actions
        Positioned(
          left: 20,
          right: 20,
          bottom: mq.padding.bottom + 18,
          child: Opacity(
            opacity: actionsK,
            child: Transform.translate(
              offset: Offset(0, (1 - actionsK) * 18),
              child: IgnorePointer(
                ignoring: actionsK < 0.6,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.black.withValues(alpha: 0.34),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        s.t('letter_from', name: store.birdName),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          flex: 5,
                          child: OutlinedButton.icon(
                            onPressed: () => _share(s),
                            icon: const Icon(Icons.ios_share_rounded, size: 18),
                            label: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                s.t('share'),
                                maxLines: 1,
                                softWrap: false,
                                style: const TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                            ),
                            style: OutlinedButton.styleFrom(
                              foregroundColor: Colors.white,
                              backgroundColor: Colors.black.withValues(
                                alpha: 0.36,
                              ),
                              side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.48),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 14,
                              ),
                              fixedSize: const Size.fromHeight(48),
                              shape: const StadiumBorder(),
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          flex: 6,
                          child: PostGoldButton(
                            label: s.t('done'),
                            icon: Icons.check_rounded,
                            loading: _busy,
                            onPressed: _busy ? null : _done,
                            dense: true,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextButton.icon(
                      onPressed: () => _report(s),
                      icon: Icon(
                        Icons.flag_outlined,
                        size: 15,
                        color: Colors.white.withValues(alpha: 0.85),
                      ),
                      label: Text(
                        s.t('report'),
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.85),
                          fontSize: 12.5,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.black.withValues(alpha: 0.24),
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.16),
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 6,
                        ),
                        minimumSize: const Size(0, 36),
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                        shape: const StadiumBorder(),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
