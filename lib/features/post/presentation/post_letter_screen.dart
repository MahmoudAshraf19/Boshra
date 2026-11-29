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
import 'post_widgets.dart';

/// Reading a letter that a stranger sent: Bushra lands with a scroll, it unrolls, the text is
/// written onto the paper; then Share · Done (· Report).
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
  PostSky _sky = PostSky.at(DateTime.now());
  PostPaperLayout? _layout;
  Size? _layoutFor;
  late final String _text;
  late final PostStrings
  _letterStrings; // language of the LETTER (direction, fonts)
  bool _busy = false;

  @override
  void initState() {
    super.initState();
    final i = store.inbox;
    _text = i?.text ?? '';
    _letterStrings = PostStrings.forLang(i?.lang);
    HapticFeedback.lightImpact();
    if (i == null)
      WidgetsBinding.instance.addPostFrameCallback(
        (_) => mounted ? Navigator.of(context).maybePop() : null,
      );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sky = PostSky.forTheme(
      DateTime.now(),
      dark: Theme.of(context).brightness == Brightness.dark,
    );
    if (MediaQuery.disableAnimationsOf(context) && _c.value < 1) {
      _c.value = 1; // "reduce motion": no flying, unrolling or writing – the letter is just there
    }
  }

  /// Tap anywhere to skip the 6-second reveal (the buttons used to be locked until it ended).
  void _skipAhead() {
    if (_c.value >= 0.84) return;
    _c.animateTo(
      1,
      duration: const Duration(milliseconds: 650),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  Future<void> _done() async {
    if (_busy) return;
    HapticFeedback.mediumImpact();
    setState(() => _busy = true);
    await store.markRead();
    if (mounted) Navigator.of(context).pop();
  }

  Future<void> _share(BuildContext btn, PostStrings s) async {
    // anchor for the iPad share popover
    Rect? origin;
    final box = btn.findRenderObject();
    if (box is RenderBox && box.hasSize) {
      origin = box.localToGlobal(Offset.zero) & box.size;
    }
    try {
      final code = await SadaqaJariyaScreen.inviteCode();
      await Share.share(
        '“$_text”\n\n— ${s.t('letter_from', name: store.birdName)}\n${SadaqaJariyaScreen.link(code)}',
        sharePositionOrigin: origin,
      );
    } catch (_) {}
  }

  Future<void> _report(PostStrings s) async {
    final reasons = <String, String>{
      'inappropriate': s.t('r_inappropriate'),
      'contact': s.t('r_contact'),
      'name': s.t('r_name'),
      'spam': s.t('r_spam'),
      'other': s.t('r_other'),
    };
    final t = PostTheme.of(context);
    final pick = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (ctx) => Directionality(
        textDirection: s.isRtl ? TextDirection.rtl : TextDirection.ltr,
        child: PostSheet(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  s.t('report_q'),
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                    color: t.text,
                  ),
                ),
              ),
              for (final e in reasons.entries)
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                  leading: Icon(Icons.flag_outlined, color: t.textSoft),
                  title: Text(
                    e.value,
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: t.text,
                    ),
                  ),
                  onTap: () => Navigator.pop(ctx, e.key),
                ),
            ],
          ),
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
    return MediaQuery.withClampedTextScaling(
      minScaleFactor: 1,
      maxScaleFactor: 1.3,
      child: Scaffold(
        backgroundColor: Colors.black,
        body: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: _skipAhead,
          child: LayoutBuilder(
            builder: (context, box) {
              final size = box.biggest;
              if (_layout == null || _layoutFor != size) {
                _layout = PostPaperLayout.compute(
                  text: _text,
                  rtl: _letterStrings.isRtl,
                  width: size.width * 0.86,
                  maxHeight: size.height * 0.46,
                );
                _layoutFor = size;
              }
              return AnimatedBuilder(
                animation: _c,
                builder: (_, __) =>
                    _scene(context, size, s, _c.value * _total),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _scene(BuildContext context, Size size, PostStrings s, double T) {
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

    final birdPose = PostBirdPose(
      flap: 0.5 + 0.5 * math.sin(T * 14) * (1 - seg(T, 1.0, 1.6)),
      perched: false,
      eyes: T > 2.4 ? PostEyes.happy : PostEyes.open,
      tilt: -0.06 * (1 - seg(T, 0.9, 1.5)),
      hug: seg(T, 0.9, 1.3) * (1 - seg(T, 1.5, 1.9)),
    );
    Widget birdAt(PostBirdLayer layer) => Positioned(
      left: birdTop.dx,
      top: birdTop.dy,
      width: B,
      height: B,
      child: CustomPaint(painter: PostBirdPainter(birdPose, layer: layer)),
    );
    final bird = birdAt(PostBirdLayer.all);
    final birdFront = birdAt(PostBirdLayer.front);
    final paper = Positioned(
      left: scrollCenter.dx - paperW / 2,
      top: scrollCenter.dy - paperH / 2,
      width: paperW,
      height: paperH,
      child: Transform.scale(
        scale: scale,
        child: CustomPaint(
          painter: PostPaperPainter(layout: layout, reveal: reveal, roll: roll),
        ),
      ),
    );

    final actionsK = easeOut(seg(T, 4.6, 5.4));
    final bottom = MediaQuery.of(context).padding.bottom;

    return Directionality(
      textDirection: s.isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(
            painter: PostCityPainter(
              sky: _sky,
              scroll: T * 14,
              time: T,
              ledge: 0,
            ),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.30),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.35),
                  ],
                ),
              ),
            ),
          ),
          bird,
          paper,
          birdFront,
          SafeArea(
            child: Align(
              alignment: Alignment.topCenter,
              child: Row(
                children: [
                  Padding(
                    padding: const EdgeInsetsDirectional.only(start: 12, end: 12, top: 6),
                    child: PostGlassIconButton(
                      icon: PostGlassIconButton.back(context),
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                  ),
                  Expanded(
                    child: Opacity(
                      opacity: easeOut(seg(T, 0.8, 1.6)),
                      child: Text(
                        s.t('letter_title'),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 19,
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
          Positioned(
            left: 16,
            right: 16,
            bottom: bottom + 14,
            child: Opacity(
              opacity: actionsK,
              child: Transform.translate(
                offset: Offset(0, (1 - actionsK) * 18),
                child: IgnorePointer(
                  ignoring: actionsK < 0.6,
                  child: PostGlass(
                    radius: 28,
                    padding: const EdgeInsets.fromLTRB(14, 14, 14, 6),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          s.t('letter_from', name: store.birdName),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 12),
                        // Share used to get only a third of the width, so the Arabic label broke into two lines.
                        // Now the primary action and Share split the row almost evenly, and the label can only
                        // ever shrink – never wrap.
                        Row(
                          children: [
                            Expanded(
                              flex: 5,
                              child: Builder(
                                builder: (btn) => PostGlassButton(
                                  label: s.t('share'),
                                  icon: Icons.ios_share_rounded,
                                  onPressed: () => _share(btn, s),
                                ),
                              ),
                            ),
                            const SizedBox(width: 10),
                            Expanded(
                              flex: 6,
                              child: PostGoldButton(
                                label: s.t('amen'),
                                loading: _busy,
                                onPressed: _busy ? null : _done,
                                dense: true,
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        TextButton.icon(
                          onPressed: () => _report(s),
                          icon: Icon(
                            Icons.flag_outlined,
                            size: 16,
                            color: Colors.white.withValues(alpha: 0.75),
                          ),
                          label: Text(
                            s.t('report'),
                            maxLines: 1,
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.75),
                              fontSize: 12.5,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
