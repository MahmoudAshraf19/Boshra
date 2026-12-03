import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../more/presentation/screens/privacy_screen.dart';
import '../data/post_check.dart';
import '../data/post_models.dart';
import '../data/post_store.dart';
import '../data/post_strings.dart';
import 'post_art.dart';
import 'post_bird.dart';
import 'post_letter_screen.dart';
import 'post_send_scene.dart';
import 'post_theme.dart';
import 'post_widgets.dart';

/// Bushra's Post – write a letter, watch Bushra take it, follow where yours is, open one that came for you.
class PostScreen extends StatefulWidget {
  const PostScreen({super.key, this.openInbox = false});

  /// Open the waiting letter right away (used when coming from a notification / the garden).
  final bool openInbox;

  @override
  State<PostScreen> createState() => _PostScreenState();
}

class _PostScreenState extends State<PostScreen> with TickerProviderStateMixin {
  final PostStore store = PostStore.instance;
  final TextEditingController _ctrl = TextEditingController();
  final FocusNode _focus = FocusNode();
  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 460),
  );

  /// Slow clock for the hero's clouds / stars (≈8 fps – cheap).
  final ValueNotifier<double> _clock = ValueNotifier<double>(0);
  Timer? _clockTimer;
  Timer? _tick;
  String? _error;
  bool _opening = false;

  @override
  void initState() {
    super.initState();
    unawaited(store.refresh());
    _tick = Timer.periodic(const Duration(seconds: 30), (_) {
      if (!mounted) return;
      if (store.isFlying)
        setState(() {}); // local countdown only — no server call
    });
    _focus.addListener(() {
      if (mounted) setState(() {});
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _clockTimer?.cancel();
    if (!MediaQuery.disableAnimationsOf(context)) {
      _clockTimer = Timer.periodic(
        const Duration(milliseconds: 125),
        (_) => _clock.value += 0.125,
      );
    }
  }

  @override
  void dispose() {
    _tick?.cancel();
    _clockTimer?.cancel();
    _clock.dispose();
    _shake.dispose();
    _ctrl.dispose();
    _focus.dispose();
    super.dispose();
  }

  Future<void> _start() async {
    if (!mounted) return;
    if (!store.consent) {
      final ok = await showPostOnboarding(context);
      if (!mounted) return;
      if (!ok) {
        Navigator.of(context).maybePop();
        return;
      }
    }
    if (widget.openInbox) {
      // the letter may still be on its way from the server (push opened the app)
      if (!store.hasInbox) await store.refresh(force: true);
      if (mounted && store.hasInbox) _openLetter();
    }
  }

  Future<void> _openLetter() async {
    if (_opening) return;
    _opening = true;
    await Navigator.of(context)
        .push(MaterialPageRoute(builder: (_) => const PostLetterScreen()));
    _opening = false;
  }

  String _errText(PostStrings s, String code) {
    switch (code) {
      case 'empty':
      case 'too_short':
      case 'profanity':
      case 'phone':
      case 'link':
      case 'email':
      case 'handle':
      case 'contact':
      case 'name':
      case 'spam':
      case 'blocked':
      case 'network':
      case 'unknown':
        return s.t('err_$code', n: PostConfig.maxChars);
      case 'too_long':
        return s.t('err_too_long', n: PostConfig.maxChars);
      case 'daily_limit':
        return s.t('err_daily');
      case 'consent_required':
        return s.t('err_consent');
      default:
        return s.t('err_unknown');
    }
  }

  Future<void> _send() async {
    FocusScope.of(context).unfocus();
    setState(() => _error = null);
    final text = PostCheck.clean(_ctrl.text);
    final out = await store.send(text);
    if (!mounted) return;
    if (!out.ok) {
      HapticFeedback.mediumImpact();
      setState(() => _error = out.code);
      _shake.forward(from: 0);
      return;
    }
    _ctrl.clear();
    final lang = PostStrings.normalize(
      Localizations.localeOf(context).languageCode,
    );
    await Navigator.of(context).push(
      PageRouteBuilder<bool>(
        opaque: true,
        transitionDuration: const Duration(milliseconds: 500),
        pageBuilder: (_, __, ___) => PostSendScene(
          text: text,
          lang: lang,
          returnAt: out.returnAt!,
          birdName: store.birdName,
          quick: store.sentCount > 3,
        ),
        transitionsBuilder: (_, a, __, child) =>
            FadeTransition(opacity: a, child: child),
      ),
    );
    if (mounted) setState(() {});
  }

  // ═════════════════════════════════════════════════════════════════ build
  @override
  Widget build(BuildContext context) {
    final c = PostPalette.of(context);
    final s = PostStrings.of(context);
    final mq = MediaQuery.of(context);
    final heroH =
        math.min(math.max(mq.size.height * 0.30, 210.0), 300.0) +
        mq.padding.top;
    const overlap = 30.0;
    const bird = 96.0;

    return MediaQuery.withClampedTextScaling(
      minScaleFactor: 0.9,
      maxScaleFactor: 1.25,
      child: Scaffold(
        backgroundColor: c.surface,
        resizeToAvoidBottomInset: true,
        body: ListenableBuilder(
          listenable: store,
          builder: (context, _) {
            final name = store.birdName;
            return Stack(
              children: [
                // ── scrolling content (the hero scrolls away with it)
                Positioned.fill(
                  child: SingleChildScrollView(
                    keyboardDismissBehavior:
                        ScrollViewKeyboardDismissBehavior.onDrag,
                    physics: const BouncingScrollPhysics(
                      parent: AlwaysScrollableScrollPhysics(),
                    ),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        SizedBox(
                          height: heroH,
                          width: double.infinity,
                          child: _hero(c, name, s),
                        ),
                        Padding(
                          padding: EdgeInsets.only(top: heroH - overlap),
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.fromLTRB(18, 26, 18, 34),
                            decoration: BoxDecoration(
                              color: c.surface,
                              borderRadius: const BorderRadius.vertical(
                                top: Radius.circular(32),
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(
                                    alpha: c.dark ? 0.35 : 0.10,
                                  ),
                                  blurRadius: 24,
                                  offset: const Offset(0, -8),
                                ),
                              ],
                            ),
                            child: _body(context, c, s, name),
                          ),
                        ),
                        // Bushra stands on the edge of the sheet
                        PositionedDirectional(
                          top: heroH - overlap - bird * 0.92,
                          end: 30,
                          child: IgnorePointer(
                            child: PostBirdLive(
                              size: bird,
                              holdScroll: !store.canSendToday,
                              eyes: _focus.hasFocus && _ctrl.text.isNotEmpty
                                  ? PostEyes.happy
                                  : null,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                // ── top bar (always visible)
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: _topBar(context, s, name),
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  Widget _hero(PostPalette c, String name, PostStrings s) {
    final sky = PostSky.forTheme(DateTime.now(), c.dark);
    return Stack(
      fit: StackFit.expand,
      children: [
        RepaintBoundary(
          child: ValueListenableBuilder<double>(
            valueListenable: _clock,
            builder: (_, t, __) => CustomPaint(
              painter: PostCityPainter(
                sky: sky,
                scroll: t * 6,
                time: t,
                ledge: 0,
              ),
            ),
          ),
        ),
        // legibility scrim
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Colors.black.withValues(alpha: 0.40),
                Colors.transparent,
                Colors.black.withValues(alpha: 0.15),
              ],
              stops: const [0, 0.5, 1],
            ),
          ),
        ),
        PositionedDirectional(
          start: 22,
          end: 150,
          bottom: 52,
          child: Text(
            s.t('title', name: name),
            maxLines: 2,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 26,
              height: 1.15,
              fontWeight: FontWeight.w900,
              shadows: [Shadow(color: Colors.black54, blurRadius: 14)],
            ),
          ),
        ),
      ],
    );
  }

  Widget _topBar(BuildContext context, PostStrings s, String name) {
    return SafeArea(
      bottom: false,
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(10, 6, 10, 0),
        child: Row(
          children: [
            PostGlassButton(
              icon: Icons.arrow_back_rounded,
              mirror: true,
              tooltip: MaterialLocalizations.of(context).backButtonTooltip,
              onTap: () => Navigator.of(context).maybePop(),
            ),
            const Spacer(),
            PostGlassButton(
              icon: Icons.tune_rounded,
              tooltip: s.t('set_title', name: name),
              onTap: () => showPostSettings(context),
            ),
          ],
        ),
      ),
    );
  }

  // ═════════════════════════════════════════════════════════════════ body
  Widget _body(
    BuildContext context,
    PostPalette c,
    PostStrings s,
    String name,
  ) {
    var i = 0;
    Widget stagger(Widget w) => PostEntrance(
      delay: Duration(milliseconds: 70 * (i++)),
      child: w,
    );
    final canSend = store.canSendToday;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(height: 14), // room for Bushra's feet
        if (store.hasInbox) ...[
          stagger(_inboxBanner(c, s)),
          const SizedBox(height: 16),
        ],
        if (canSend) ...[
          stagger(_header(c, s, name)),
          const SizedBox(height: 14),
          stagger(_paperCard(context, c, s)),
          _errorBanner(c, s),
          const SizedBox(height: 16),
          stagger(
            PostGoldButton(
              label: s.t('send', name: name),
              icon: Icons.send_rounded,
              mirrorIcon: true,
              loading: store.busy,
              onPressed: store.busy ? null : _send,
            ),
          ),
          const SizedBox(height: 14),
          stagger(_notice(c, s)),
        ] else ...[
          stagger(_sentCard(c, s, name)),
        ],
        const SizedBox(height: 14),
        stagger(_receiveChip(c, s)),
      ],
    );
  }

  Widget _header(PostPalette c, PostStrings s, String name) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          s.t('compose_head'),
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.w900,
            color: c.onSurface,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          s.t('sub', name: name),
          style: TextStyle(fontSize: 13.5, height: 1.5, color: c.muted),
        ),
      ],
    );
  }

  // ── the paper note
  Widget _paperCard(BuildContext context, PostPalette c, PostStrings s) {
    final dir = PostText.of(_ctrl.text, Directionality.of(context));
    final len = _ctrl.text.runes.length;
    final base = TextStyle(
      fontFamily: 'Amiri',
      fontSize: 19,
      height: 36 / 19,
      color: c.ink,
    );
    return AnimatedBuilder(
      animation: _shake,
      builder: (_, child) => Transform.translate(
        offset: Offset(
          math.sin(_shake.value * math.pi * 6) * 9 * (1 - _shake.value),
          0,
        ),
        child: child,
      ),
      child: PostPaper(
        padding: const EdgeInsets.fromLTRB(18, 14, 18, 10),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 26,
                  height: 26,
                  decoration: const BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: LinearGradient(
                      colors: [PostPalette.goldLight, PostPalette.goldDeep],
                    ),
                  ),
                  child: const Icon(
                    Icons.mail_rounded,
                    size: 14,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    s.t('paper_to'),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: 'Amiri',
                      fontSize: 15,
                      fontWeight: FontWeight.w700,
                      color: c.ink.withValues(alpha: 0.7),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            Container(height: 1, color: c.paperRule),
            CustomPaint(
              painter: _RulesPainter(36, c.paperRule),
              child: ConstrainedBox(
                constraints: const BoxConstraints(minHeight: 36.0 * 5),
                child: TextField(
                  controller: _ctrl,
                  focusNode: _focus,
                  minLines: 5,
                  maxLines: null,
                  textDirection: dir,
                  textAlign: TextAlign.start,
                  keyboardType: TextInputType.multiline,
                  textInputAction: TextInputAction.newline,
                  textCapitalization: TextCapitalization.sentences,
                  inputFormatters: [
                    LengthLimitingTextInputFormatter(PostConfig.maxChars + 20),
                  ],
                  onChanged: (_) => setState(() => _error = null),
                  style: base,
                  strutStyle: const StrutStyle(
                    fontFamily: 'Amiri',
                    fontSize: 19,
                    height: 36 / 19,
                    forceStrutHeight: true,
                  ),
                  cursorColor: PostPalette.goldDeep,
                  decoration: InputDecoration(
                    isCollapsed: true,
                    border: InputBorder.none,
                    hintText: s.t('hint'),
                    hintStyle: base.copyWith(
                      color: c.ink.withValues(alpha: 0.36),
                    ),
                  ),
                ),
              ),
            ),
            Row(
              children: [
                const Spacer(),
                PostCharRing(used: len, max: PostConfig.maxChars),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _errorBanner(PostPalette c, PostStrings s) {
    return AnimatedSize(
      duration: const Duration(milliseconds: 260),
      curve: Curves.easeOutCubic,
      alignment: Alignment.topCenter,
      child: _error == null
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.only(top: 12),
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: c.dangerBg,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: c.danger.withValues(alpha: 0.45)),
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.shield_outlined, color: c.danger, size: 20),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _errText(s, _error!),
                        style: TextStyle(
                          color: c.danger,
                          fontSize: 13.5,
                          height: 1.45,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }

  /// The responsibility notice – quiet, never in the way.
  Widget _notice(PostPalette c, PostStrings s) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: c.goldTint.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline_rounded, size: 16, color: c.accent),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              s.t('disclaimer'),
              style: TextStyle(color: c.muted, fontSize: 11.8, height: 1.5),
            ),
          ),
        ],
      ),
    );
  }

  // ── a letter is waiting for me
  Widget _inboxBanner(PostPalette c, PostStrings s) {
    return GestureDetector(
      onTap: () {
        HapticFeedback.selectionClick();
        _openLetter();
      },
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(8, 8, 14, 8),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [PostPalette.goldLight, PostPalette.goldDeep],
          ),
          borderRadius: BorderRadius.circular(22),
          boxShadow: [
            BoxShadow(
              color: PostPalette.goldDeep.withValues(alpha: 0.35),
              blurRadius: 18,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: Row(
          children: [
            const SizedBox(
              width: 62,
              height: 62,
              child: PostBirdLive(
                size: 62,
                holdScroll: true,
                eyes: PostEyes.happy,
              ),
            ),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                s.t('inbox_banner'),
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 14,
                  height: 1.4,
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                s.t('inbox_open'),
                style: const TextStyle(
                  color: PostPalette.goldDeep,
                  fontWeight: FontWeight.w900,
                  fontSize: 13,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── already sent today: where is my letter?
  Widget _sentCard(PostPalette c, PostStrings s, String name) {
    final o = store.outbox;
    String status;
    String? detail;
    var step = 0;
    var state = PostStepState.normal;
    var waiting = false;
    if (o == null) {
      status = s.t('sent_sub');
    } else if (store.isFlying) {
      step = 1;
      status = s.t('st_flying', name: name);
      detail = s.t('st_flying_min', min: store.flightMinutesLeft);
    } else {
      switch (o.status) {
        case 'delivered':
          step = 2;
          status = s.t('st_delivered');
        case 'read':
          step = 3;
          status = s.t('st_read');
        case 'expired':
          step = 1;
          state = PostStepState.failed;
          status = s.t('st_expired');
        case 'removed':
          step = 1;
          state = PostStepState.failed;
          status = s.t('st_removed');
        case 'waiting':
          step = 1;
          waiting = true;
          state = PostStepState.waiting;
          status = s.t('st_waiting', name: name);
        default:
          step = 1;
          waiting = true;
          state = PostStepState.waiting;
          status = s.t('st_back_waiting', name: name);
      }
    }
    return PostCard(
      padding: const EdgeInsets.fromLTRB(18, 22, 18, 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            s.t('sent_title'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: c.onSurface,
            ),
          ),
          const SizedBox(height: 18),
          PostStepper(
            labels: [
              s.t('step_sent'),
              waiting ? s.t('step_waiting') : s.t('step_way'),
              s.t('step_delivered'),
              s.t('step_read'),
            ],
            icons: const [
              Icons.edit_note_rounded,
              Icons.flutter_dash,
              Icons.mail_rounded,
              Icons.done_all_rounded,
            ],
            current: step,
            state: state,
          ),
          const SizedBox(height: 18),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
            decoration: BoxDecoration(
              color: state == PostStepState.failed ? c.dangerBg : c.goldTint,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Column(
              children: [
                Text(
                  status,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14.5,
                    fontWeight: FontWeight.w700,
                    color: state == PostStepState.failed
                        ? c.danger
                        : c.onSurface,
                    height: 1.45,
                  ),
                ),
                if (detail != null) ...[
                  const SizedBox(height: 3),
                  Text(
                    detail,
                    style: TextStyle(fontSize: 12.5, color: c.muted),
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            s.t('sent_sub'),
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12.5, color: c.muted, height: 1.45),
          ),
        ],
      ),
    );
  }

  Widget _receiveChip(PostPalette c, PostStrings s) {
    final on = store.consent && store.receive;
    return Align(
      alignment: AlignmentDirectional.center,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: () => showPostSettings(context),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
            decoration: BoxDecoration(
              color: (on ? c.success : c.muted).withValues(alpha: 0.12),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(
                  on
                      ? Icons.mark_email_read_rounded
                      : Icons.unsubscribe_outlined,
                  size: 16,
                  color: on ? c.success : c.muted,
                ),
                const SizedBox(width: 8),
                Text(
                  on ? s.t('recv_on') : s.t('recv_off'),
                  style: TextStyle(
                    fontSize: 12.5,
                    fontWeight: FontWeight.w700,
                    color: on ? c.success : c.muted,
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

/// Faint ruled lines under the handwriting field.
class _RulesPainter extends CustomPainter {
  const _RulesPainter(this.step, this.color);
  final double step;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final p = Paint()
      ..color = color
      ..strokeWidth = 1;
    for (var y = step - 5; y < size.height; y += step) {
      canvas.drawLine(Offset(0, y), Offset(size.width, y), p);
    }
  }

  @override
  bool shouldRepaint(covariant _RulesPainter old) =>
      old.step != step || old.color != color;
}

// ═════════════════════════════════════════════════════════════════ onboarding + settings sheets
/// First-run explanation + consent. Returns true when the person agreed.
Future<bool> showPostOnboarding(BuildContext context) async {
  final r = await showModalBottomSheet<bool>(
    context: context,
    isScrollControlled: true,
    isDismissible: false,
    enableDrag: false,
    backgroundColor: Colors.transparent,
    constraints: BoxConstraints(
      maxHeight: MediaQuery.of(context).size.height * 0.94,
    ),
    builder: (_) => const _OnboardingSheet(),
  );
  return r == true;
}

class _OnboardingSheet extends StatefulWidget {
  const _OnboardingSheet();

  @override
  State<_OnboardingSheet> createState() => _OnboardingSheetState();
}

class _OnboardingSheetState extends State<_OnboardingSheet> {
  bool _receive = true;
  bool _busy = false;

  Future<void> _start() async {
    setState(() => _busy = true);
    final ok = await PostStore.instance.acceptConsent(receiveLetters: _receive);
    if (!mounted) return;
    if (!ok) {
      final s = PostStrings.of(context);
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(s.t('err_network'))));
    }
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final c = PostPalette.of(context);
    final s = PostStrings.of(context);
    final name = PostStore.instance.birdName;

    Widget point(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PostIconCircle(icon: icon),
          const SizedBox(width: 14),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 13.8,
                  height: 1.55,
                  color: c.onSurface,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
        ],
      ),
    );

    return PostSheet(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: SizedBox(
                height: 96,
                child: PostBirdLive(size: 96, holdScroll: true),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              s.t('on_title', name: name),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.w900,
                color: c.onSurface,
              ),
            ),
            const SizedBox(height: 18),
            point(Icons.edit_note_rounded, s.t('on_p1', name: name)),
            point(Icons.mark_email_unread_rounded, s.t('on_p2')),
            point(Icons.lock_outline_rounded, s.t('on_p3')),
            const SizedBox(height: 2),
            PostCard(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              radius: 18,
              child: SwitchListTile.adaptive(
                value: _receive,
                onChanged: _busy ? null : (v) => setState(() => _receive = v),
                activeColor: PostPalette.goldDeep,
                title: Text(
                  s.t('on_receive'),
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w800,
                    color: c.onSurface,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            PostGoldButton(
              label: s.t('on_start'),
              icon: Icons.check_rounded,
              loading: _busy,
              onPressed: _busy ? null : _start,
            ),
            const SizedBox(height: 4),
            TextButton(
              onPressed: _busy ? null : () => Navigator.of(context).pop(false),
              child: Text(
                s.t('on_later'),
                style: TextStyle(color: c.muted, fontWeight: FontWeight.w700),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Receive on/off, delete my data, link to the privacy page.
Future<void> showPostSettings(BuildContext context) async {
  final store = PostStore.instance;
  if (!store.consent) {
    final ok = await showPostOnboarding(context);
    if (!ok || !context.mounted) return;
  }
  if (!context.mounted) return;
  await showModalBottomSheet<void>(
    context: context,
    backgroundColor: Colors.transparent,
    isScrollControlled: true,
    constraints: BoxConstraints(
      maxHeight: MediaQuery.of(context).size.height * 0.9,
    ),
    builder: (_) => const _SettingsSheet(),
  );
}

class _SettingsSheet extends StatelessWidget {
  const _SettingsSheet();

  @override
  Widget build(BuildContext context) {
    final c = PostPalette.of(context);
    final s = PostStrings.of(context);
    final store = PostStore.instance;
    return PostSheet(
      child: ListenableBuilder(
        listenable: store,
        builder: (context, _) => SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Row(
                children: [
                  const SizedBox(
                    width: 48,
                    height: 48,
                    child: PostBirdLive(size: 48, holdScroll: true),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      s.t('set_title', name: store.birdName),
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w900,
                        color: c.onSurface,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              PostCard(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                radius: 18,
                child: SwitchListTile.adaptive(
                  value: store.receive,
                  onChanged: (v) => store.setReceive(v),
                  activeColor: PostPalette.goldDeep,
                  title: Text(
                    s.t('set_receive'),
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      color: c.onSurface,
                    ),
                  ),
                  subtitle: Text(
                    s.t('set_receive_sub'),
                    style: TextStyle(
                      color: c.muted,
                      fontSize: 12.5,
                      height: 1.4,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              PostCard(
                padding: EdgeInsets.zero,
                radius: 18,
                child: Column(
                  children: [
                    ListTile(
                      leading: PostIconCircle(
                        icon: Icons.privacy_tip_outlined,
                        size: 36,
                      ),
                      title: Text(
                        s.t('set_privacy'),
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: c.onSurface,
                        ),
                      ),
                      trailing: Icon(
                        Icons.chevron_right_rounded,
                        color: c.muted,
                      ),
                      onTap: () {
                        Navigator.of(context).pop();
                        Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => PrivacyScreen()),
                        );
                      },
                    ),
                    Divider(height: 1, color: c.divider),
                    ListTile(
                      leading: PostIconCircle(
                        icon: Icons.delete_outline_rounded,
                        size: 36,
                        color: c.danger,
                      ),
                      title: Text(
                        s.t('set_delete'),
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          color: c.danger,
                        ),
                      ),
                      onTap: () async {
                        final ok = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            content: Text(s.t('set_delete_q')),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: Text(s.t('cancel')),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, true),
                                child: Text(
                                  s.t('confirm'),
                                  style: TextStyle(color: c.danger),
                                ),
                              ),
                            ],
                          ),
                        );
                        if (ok != true || !context.mounted) return;
                        final done = await store.deleteMyData();
                        if (!context.mounted) return;
                        Navigator.of(context).pop();
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(
                            content: Text(
                              done
                                  ? s.t('set_delete_done')
                                  : s.t('err_network'),
                            ),
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
