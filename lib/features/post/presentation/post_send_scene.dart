import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/post_strings.dart';
import 'post_art.dart';
import 'post_bird.dart';
import 'post_theme.dart';

/// The send ceremony (~17 s, skippable, shorter after the first uses):
///  1. Bushra flies in, dips the quill in the ink and writes the letter by hand on old paper
///  2. rolls it into a scroll with a ribbon and takes it
///  3. opens an old map, searches, winks and points at a place
///  4. flies off across the city skyline (mosque, minarets, palms) with parallax layers
/// Pops with `true` when done. The letter is ALREADY sent when this scene starts.
class PostSendScene extends StatefulWidget {
  const PostSendScene({
    super.key,
    required this.text,
    required this.lang,
    required this.returnAt,
    required this.birdName,
    this.quick = false,
  });

  final String text;
  final String lang;
  final DateTime returnAt;
  final String birdName;

  /// Shorter version (used once the person has sent a few letters).
  final bool quick;

  @override
  State<PostSendScene> createState() => _PostSendSceneState();
}

class _PostSendSceneState extends State<PostSendScene>
    with SingleTickerProviderStateMixin {
  // timeline, in seconds
  static const _total = 17.4;
  static const _tIntroEnd = 1.0,
      _tDipStart = 1.0,
      _tDipEnd = 1.7,
      _tToPaperEnd = 2.6;
  static const _tWriteStart = 2.6, _tWriteEnd = 6.6;
  static const _tRollStart = 7.2,
      _tRollEnd = 8.4,
      _tPickStart = 8.4,
      _tPickEnd = 9.1;
  static const _tMapIn = 9.0,
      _tSearch = 9.8,
      _tFound = 11.4,
      _tMapOut = 12.1,
      _tFlyStart = 12.7;
  static const _tSkipTo = 15.6;

  late final AnimationController _c;
  late final PostStrings _s = PostStrings.forLang(widget.lang);
  late PostSky _sky;
  bool _dark = false;
  bool _textRtl = false;
  bool? _layoutDark;
  PostPaperLayout? _layout;
  Size? _layoutFor;
  bool _closed = false;

  @override
  void initState() {
    super.initState();
    HapticFeedback.lightImpact();
    _c =
        AnimationController(
            vsync: this,
            duration: Duration(milliseconds: widget.quick ? 8800 : 19500),
          )
          ..addStatusListener((st) {
            if (st == AnimationStatus.completed)
              Future.delayed(const Duration(milliseconds: 1500), _finish);
          })
          ..forward();
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _finish() {
    if (_closed || !mounted) return;
    _closed = true;
    Navigator.of(context).pop(true);
  }

  void _skip() {
    _c.value = _tSkipTo / (_total + 2.1);
    _c.forward();
  }

  double get _t => _c.value * (_total + 2.1);

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _dark = PostPalette.of(context).dark;
    _sky = PostSky.forTheme(DateTime.now(), _dark);
  }

  @override
  Widget build(BuildContext context) {
    // the TEXT keeps its own direction (an English letter in an Arabic app reads left-to-right and vice-versa)
    _textRtl =
        PostText.of(widget.text, Directionality.of(context)) ==
        TextDirection.rtl;
    return Scaffold(
      backgroundColor: Colors.black,
      body: LayoutBuilder(
        builder: (context, box) {
          final size = box.biggest;
          if (_layout == null || _layoutFor != size || _layoutDark != _dark) {
            _layout = PostPaperLayout.compute(
              text: widget.text,
              rtl: _textRtl,
              width: size.width * 0.84,
              maxHeight: size.height * 0.34,
              ink: PostPalette.of(context).ink,
            );
            _layoutFor = size;
            _layoutDark = _dark;
          }
          return AnimatedBuilder(
            animation: _c,
            builder: (_, __) => _frame(context, size, _t),
          );
        },
      ),
    );
  }

  // ─────────────────────────────────────────────────────────────── geometry
  Widget _frame(BuildContext context, Size size, double T) {
    final W = size.width, H = size.height;
    final B = math.min(W * 0.30, H * 0.17);
    final layout = _layout!;
    final dir = _textRtl ? 1.0 : -1.0;

    // paper
    final paperW = layout.size.width, paperH = layout.size.height;
    final paperLeft = (W - paperW) / 2, paperTop = H * 0.15;
    final paperCenter = Offset(paperLeft + paperW / 2, paperTop + paperH / 2);

    // ledge + inkwell
    final ledge = 1 - ease(seg(T, 12.3, 13.4));
    final ledgeTop = H * (0.82 + 0.20 * (1 - ledge));
    final inkW = W * 0.13, inkH = inkW * 1.1;
    final inkLeft = W * 0.80, inkTop = ledgeTop - inkH * 0.92;
    final inkTip = Offset(inkLeft + inkW / 2, inkTop + inkH * 0.26);

    // phases
    final reveal = Curves.easeInOutSine.transform(
      seg(T, _tWriteStart, _tWriteEnd),
    );
    final roll = seg(T, _tRollStart, _tRollEnd);
    final pick = ease(seg(T, _tRollEnd, _tPickEnd));
    final mapIn = easeOut(seg(T, _tMapIn, _tMapIn + 0.8));
    final mapOut = ease(seg(T, _tMapOut, _tMapOut + 0.6));
    final search = seg(T, _tSearch, _tFound);
    final found = seg(T, _tFound, _tFound + 0.7);
    final fly = seg(T, _tFlyStart, _total);
    final dip = seg(T, 1.3, 1.8);

    // map
    final mapW = W * 0.86,
        mapH = H * 0.40,
        mapLeft = (W - mapW) / 2,
        mapTop = H * 0.12;
    final pinGlobal = Offset(
      mapLeft + mapW * PostMapPainter.target.dx,
      mapTop + mapH * PostMapPainter.target.dy,
    );

    Offset tipPos(double rev) => Offset(paperLeft, paperTop) + layout.tip(rev);
    // she hovers below-and-beside the pen tip (over still-blank paper) holding the quill in the wing on that side
    Offset birdTopLeftForTip(Offset tip) =>
        Offset(tip.dx - dir * 0.81 * B - 0.5 * B, tip.dy - 0.10 * B);

    // bird position / pose over the timeline
    Offset topLeft;
    Offset? tipNow; // where the pen touches (quill phases)
    double tilt = 0, scale = 1, alpha = 1;
    var eyes = PostEyes.open;
    var showQuill = false;
    var holdScroll = false; // (the scroll is a separate layer)
    var flap = 0.5 + 0.5 * math.sin(T * 13) * 0.8;
    double pointAngle = double.nan;
    var sparkle = false;

    final pMid = Offset(W * 0.5 - B / 2, H * 0.58);
    final pMap = Offset(W * 0.04, H * 0.62);

    if (T < _tIntroEnd) {
      final k = easeOut(seg(T, 0, _tIntroEnd));
      final from = birdTopLeftForTip(inkTip.translate(-W * 0.7, -H * 0.10));
      final to = birdTopLeftForTip(inkTip.translate(0, -B * 0.55));
      topLeft = Offset.lerp(from, to, k)!;
      tipNow = Offset.lerp(
        inkTip.translate(-W * 0.7, -H * 0.10),
        inkTip.translate(0, -B * 0.55),
        k,
      );
      showQuill = true;
      tilt = dir * 0.08;
    } else if (T < _tDipEnd) {
      final k = ease(seg(T, _tDipStart, _tDipStart + 0.45));
      final bob = T > 1.3 && T < 1.75
          ? math.sin((T - 1.3) * 9) * 0.04 * B
          : 0.0;
      final tip = Offset.lerp(
        inkTip.translate(0, -B * 0.55),
        inkTip,
        k,
      )!.translate(0, bob);
      topLeft = birdTopLeftForTip(tip);
      tipNow = tip;
      showQuill = true;
      eyes = PostEyes.lookDown;
      tilt = dir * 0.08;
    } else if (T < _tToPaperEnd) {
      final k = ease(seg(T, _tDipEnd, _tToPaperEnd));
      final tip = Offset.lerp(inkTip, tipPos(0), k)!;
      topLeft = birdTopLeftForTip(tip);
      tipNow = tip;
      showQuill = true;
      eyes = PostEyes.lookDown;
      tilt = dir * 0.08;
    } else if (T < _tWriteEnd) {
      final jitter = math.sin(T * 22) * 0.012 * B;
      final tip = tipPos(reveal).translate(0, jitter);
      topLeft = birdTopLeftForTip(tip);
      tipNow = tip;
      showQuill = true;
      eyes = PostEyes.lookDown;
      tilt = dir * 0.08;
      flap = 0.45 + 0.25 * math.sin(T * 12);
    } else if (T < _tRollStart) {
      final k = ease(seg(T, _tWriteEnd, _tRollStart));
      topLeft = Offset.lerp(birdTopLeftForTip(tipPos(1)), pMid, k)!;
      tipNow = tipPos(1);
      eyes = PostEyes.happy;
      showQuill = T < _tWriteEnd + 0.25;
    } else if (T < _tMapIn) {
      topLeft = pMid.translate(0, math.sin(T * 3) * 0.02 * B);
      eyes = roll > 0.5 ? PostEyes.happy : PostEyes.open;
      flap = 0.3 + 0.12 * math.sin(T * 8);
    } else if (T < _tFlyStart) {
      final k = ease(seg(T, _tMapIn, _tMapIn + 0.8));
      topLeft = Offset.lerp(
        pMid,
        pMap,
        k,
      )!.translate(0, math.sin(T * 3) * 0.02 * B);
      flap = 0.3 + 0.12 * math.sin(T * 8);
      eyes = T < _tSearch
          ? PostEyes.open
          : (T < _tFound ? PostEyes.lookDown : PostEyes.open);
      if (T >= _tFound) {
        // wink + point at the pin
        final shoulder = topLeft + Offset(0.69 * B, 0.60 * B);
        final target = math.atan2(
          pinGlobal.dy - shoulder.dy,
          pinGlobal.dx - shoulder.dx,
        );
        final pk = easeOut(seg(T, _tFound, _tFound + 0.5));
        pointAngle = lerpDouble(0.375, target, pk)!;
        if (T >= _tFound + 0.35) {
          eyes = PostEyes.wink;
          sparkle = true;
        }
      }
    } else {
      // flight
      final x1 = lerpDouble(
        pMap.dx,
        W * 0.50 - B / 2,
        easeOut(seg(fly, 0, 0.5)),
      )!;
      final x = lerpDouble(x1, W * 0.64 - B / 2, seg(fly, 0.5, 1))!;
      final y1 = lerpDouble(pMap.dy, H * 0.34, ease(seg(fly, 0, 0.6)))!;
      final y =
          lerpDouble(y1, H * 0.20, ease(seg(fly, 0.6, 1)))! +
          math.sin(T * 5) * 0.012 * H;
      topLeft = Offset(x, y);
      scale = lerpDouble(1, 0.62, easeIn(seg(fly, 0.55, 1)))!;
      alpha = 1 - seg(T, 16.5, _total);
      tilt = -0.14;
      flap = 0.5 + 0.5 * math.sin(T * 20);
      eyes = PostEyes.happy;
    }

    // keep her on screen (after the fly-in); the quill reaches the pen tip from wherever she is
    if (tipNow != null && T >= _tIntroEnd) {
      topLeft = Offset(topLeft.dx.clamp(4.0, W - B - 4).toDouble(), topLeft.dy);
    }
    final quillLocal = tipNow == null ? null : tipNow - topLeft;

    // scroll centre: paper centre → bird's belly
    Offset holdCenterFor(Offset tl, double sc) =>
        tl +
        Offset(B / 2, B / 2) +
        (Offset(0.02 * B, 0.29 * B)) * sc -
        Offset.zero;
    final holdCenter = holdCenterFor(topLeft, scale);
    final scrollCenter = Offset.lerp(paperCenter, holdCenter, pick)!;
    final scrollScale =
        lerpDouble(1, (0.60 * B) / (paperW * 0.94), pick)! *
        (T >= _tFlyStart ? scale : 1.0);

    // parallax (px)
    final tau = math.max(0.0, T - _tFlyStart);
    final scroll =
        T * W * 0.02 +
        W * 1.1 * (tau < 1.2 ? tau * tau / 2.4 : 0.6 + (tau - 1.2));

    // trail
    final trail = <Offset>[];
    if (T >= _tFlyStart) {
      for (var i = 1; i <= 16; i++) {
        final tt = T - i * 0.06;
        if (tt < _tFlyStart) break;
        final ff = seg(tt, _tFlyStart, _total);
        final tx = lerpDouble(
          lerpDouble(pMap.dx, W * 0.50 - B / 2, easeOut(seg(ff, 0, 0.5)))!,
          W * 0.64 - B / 2,
          seg(ff, 0.5, 1),
        )!;
        final ty = lerpDouble(
          lerpDouble(pMap.dy, H * 0.34, ease(seg(ff, 0, 0.6)))!,
          H * 0.20,
          ease(seg(ff, 0.6, 1)),
        )!;
        trail.add(Offset(tx + B * 0.28, ty + B * 0.80));
      }
    }

    final pose = PostBirdPose(
      flap: flap,
      tilt: tilt,
      eyes: eyes,
      perched: false,
      pointAngle: pointAngle,
      quillTo: showQuill ? quillLocal : null,
      holdScroll: holdScroll,
      sparkle: sparkle,
    );

    final bird = Positioned(
      left: topLeft.dx,
      top: topLeft.dy,
      width: B,
      height: B,
      child: Opacity(
        opacity: alpha.clamp(0.0, 1.0),
        child: Transform.scale(
          scale: scale,
          alignment: Alignment.center,
          child: CustomPaint(painter: PostBirdPainter(pose)),
        ),
      ),
    );

    final paperWidget = Positioned(
      left: scrollCenter.dx - paperW / 2,
      top: scrollCenter.dy - paperH / 2,
      width: paperW,
      height: paperH,
      child: Opacity(
        opacity:
            (T < _tIntroEnd ? easeOut(seg(T, 0, 0.7)) : 1.0) *
            (1 - seg(T, 16.5, _total)),
        child: Transform.scale(
          scale: scrollScale,
          child: Transform.rotate(
            angle: lerpDouble(-0.015, -0.25, pick)!,
            child: CustomPaint(
              painter: PostPaperPainter(
                layout: layout,
                reveal: reveal,
                roll: roll,
                dark: _dark,
              ),
            ),
          ),
        ),
      ),
    );

    final mapWidget = mapIn > 0 && mapOut < 1
        ? Positioned(
            left: mapLeft,
            top: mapTop + (1 - mapIn) * H * 0.7 - mapOut * H * 0.25,
            width: mapW,
            height: mapH,
            child: Opacity(
              opacity: (1 - mapOut),
              child: CustomPaint(
                painter: PostMapPainter(
                  search: search,
                  found: found,
                  time: T,
                  dark: _dark,
                ),
              ),
            ),
          )
        : const SizedBox.shrink();

    final inkWidget = ledge > 0.01
        ? Positioned(
            left: inkLeft,
            top: inkTop,
            width: inkW,
            height: inkH,
            child: Opacity(
              opacity: ledge,
              child: CustomPaint(painter: PostInkwellPainter(dip: dip)),
            ),
          )
        : const SizedBox.shrink();

    final top = MediaQuery.of(context).padding.top;
    final bottom = MediaQuery.of(context).padding.bottom;

    // caption
    String? caption;
    if (T >= 1.0 && T < _tRollStart) {
      caption = _s.t('sc_writing', name: widget.birdName);
    } else if (T >= _tRollStart && T < _tMapIn + 0.4) {
      caption = _s.t('sc_rolling');
    } else if (T >= _tMapIn + 0.4 && T < _tMapOut) {
      caption = _s.t('sc_search');
    } else if (T >= _tMapOut && T < 15.0) {
      caption = _s.t('sc_flying');
    }

    final endK = easeOut(seg(T, 15.2, 16.2));
    final minutes = math.max(
      1,
      widget.returnAt.difference(DateTime.now()).inMinutes,
    );

    return Directionality(
      textDirection: Directionality.of(context),
      child: Stack(
        fit: StackFit.expand,
        children: [
          CustomPaint(
            painter: PostCityPainter(
              sky: _sky,
              scroll: scroll,
              time: T,
              ledge: ledge,
            ),
          ),
          inkWidget,
          if (T < _tPickStart) ...[
            paperWidget,
            bird,
          ] else ...[
            bird,
            paperWidget,
          ],
          mapWidget,
          if (trail.isNotEmpty)
            IgnorePointer(
              child: CustomPaint(
                painter: PostTrailPainter(
                  points: trail,
                  alpha: 1 - seg(T, 16.4, _total),
                ),
              ),
            ),
          // caption pill
          Positioned(
            left: 24,
            right: 24,
            bottom: bottom + H * 0.045,
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 350),
              child: caption == null
                  ? const SizedBox(key: ValueKey('none'), height: 40)
                  : Center(
                      key: ValueKey(caption),
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 10,
                        ),
                        decoration: BoxDecoration(
                          color: Colors.black.withValues(alpha: 0.38),
                          borderRadius: BorderRadius.circular(22),
                        ),
                        child: Text(
                          caption,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 14.5,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
            ),
          ),
          // end card
          if (endK > 0)
            Positioned(
              left: 28,
              right: 28,
              top: H * 0.40,
              child: Opacity(
                opacity: endK,
                child: Transform.translate(
                  offset: Offset(0, (1 - endK) * 16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _s.t('sc_done_title', name: widget.birdName),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.w800,
                          shadows: [
                            Shadow(color: Colors.black54, blurRadius: 12),
                          ],
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        _s.t('sc_done_sub', min: minutes),
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 15,
                          shadows: [
                            Shadow(color: Colors.black54, blurRadius: 10),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      FilledButton(
                        onPressed: _finish,
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFFDDA15E),
                          foregroundColor: const Color(0xFF3B2A1A),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 34,
                            vertical: 12,
                          ),
                        ),
                        child: Text(
                          _s.t('ok'),
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          // skip
          if (T > 1.2 && T < 15.0)
            Positioned(
              top: top + 8,
              right: 12,
              child: TextButton(
                onPressed: _skip,
                style: TextButton.styleFrom(
                  foregroundColor: Colors.white,
                  backgroundColor: Colors.black26,
                  shape: const StadiumBorder(),
                ),
                child: Text('${_s.t('skip')}  ›'),
              ),
            ),
        ],
      ),
    );
  }
}
