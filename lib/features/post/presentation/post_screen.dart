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
import 'post_widgets.dart';

/// Bushra's Post – write a letter, watch Bushra take it, see where yours is, open one that came for you.
///
/// What is new in this version:
///  • live privacy guard: a phone number / link / e-mail / @handle is flagged WHILE typing (offline, debounced)
///  • du'a starters for a blank page, and the draft survives leaving the screen
///  • the send button lives in a pinned bar (always reachable above the keyboard) and wakes up only when the letter is valid
///  • real flight tracker (sent → delivered → read) with the return time and a countdown to the next letter
///  • respects "reduce motion" and large text, and never wraps button labels
class PostScreen extends StatefulWidget {
  const PostScreen({super.key, this.openInbox = false});

  /// Open the waiting letter right away (used when coming from a notification / the garden).
  final bool openInbox;

  @override
  State<PostScreen> createState() => _PostScreenState();
}

/// Direction of what is being typed: first strong character wins, otherwise the UI direction.
TextDirection _dirOf(String t, TextDirection fallback) {
  for (final r in t.runes) {
    if ((r >= 0x0590 && r <= 0x08FF) ||
        (r >= 0xFB1D && r <= 0xFDFF) ||
        (r >= 0xFE70 && r <= 0xFEFF)) {
      return TextDirection.rtl;
    }
    if ((r >= 0x41 && r <= 0x5A) ||
        (r >= 0x61 && r <= 0x7A) ||
        (r >= 0xC0 && r <= 0x24F) ||
        (r >= 0x900 && r <= 0x97F)) {
      return TextDirection.ltr;
    }
  }
  return fallback;
}

/// Problems worth flagging while the person is still typing (cheap, certain, offline).
const _liveCodes = {
  'phone',
  'link',
  'email',
  'handle',
  'too_long',
  'too_many_lines',
};

class _PostScreenState extends State<PostScreen> with TickerProviderStateMixin {
  final PostStore store = PostStore.instance;
  final TextEditingController _ctrl = TextEditingController();
  final FocusNode _focus = FocusNode();
  late final AnimationController _bg = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 60),
  );
  late final AnimationController _shake = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 460),
  );
  PostSky _sky = PostSky.at(DateTime.now());
  Timer? _tick;
  Timer? _liveTimer;
  String? _error; // answer of the send attempt (local pre-check or server)
  String? _liveIssue; // instant offline check while typing
  bool _opening = false;
  bool _reduceMotion = false;

  @override
  void initState() {
    super.initState();
    unawaited(store.refresh());
    _ctrl.text = store.draft;
    _ctrl.selection = TextSelection.collapsed(offset: _ctrl.text.length);
    _focus.addListener(() => mounted ? setState(() {}) : null);
    // local clock only — no server call: flight countdown, "next letter in …", the day changing at midnight
    _tick = Timer.periodic(const Duration(seconds: 30), (_) {
      if (!mounted) return;
      if (store.isFlying || !store.canSendToday) setState(() {});
    });
    WidgetsBinding.instance.addPostFrameCallback((_) => _start());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _sky = PostSky.forTheme(
      DateTime.now(),
      dark: Theme.of(context).brightness == Brightness.dark,
    );
    // the language the person actually uses in the app (not the phone's) drives notifications too
    unawaited(store.syncLang(Localizations.localeOf(context).languageCode));
    // "reduce motion": the skyline stands still
    _reduceMotion = MediaQuery.disableAnimationsOf(context);
    if (_reduceMotion) {
      _bg.stop();
    } else if (!_bg.isAnimating) {
      _bg.repeat();
    }
  }

  @override
  void dispose() {
    store.saveDraft(_ctrl.text, now: true);
    _tick?.cancel();
    _liveTimer?.cancel();
    _bg.dispose();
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
    await Navigator.of(
      context,
    ).push(MaterialPageRoute(builder: (_) => const PostLetterScreen()));
    _opening = false;
  }

  // ───────────────────────────────────────────────────────────── typing
  void _onChanged(String v) {
    store.saveDraft(v);
    setState(() => _error = null);
    _liveTimer?.cancel();
    _liveTimer = Timer(const Duration(milliseconds: 450), () {
      if (!mounted) return;
      final c = PostCheck.check(_ctrl.text);
      setState(() => _liveIssue = _liveCodes.contains(c) ? c : null);
    });
  }

  void _useSuggestion(String text) {
    HapticFeedback.selectionClick();
    _ctrl.value = TextEditingValue(
      text: text,
      selection: TextSelection.collapsed(offset: text.length),
    );
    _onChanged(text);
    _focus.requestFocus();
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
      case 'too_many_lines':
        return s.t('err_lines', n: PostConfig.maxLines);
      case 'daily_limit':
        return s.t('err_daily');
      case 'consent_required':
        return s.t('err_consent');
      default:
        return s.t('err_unknown');
    }
  }

  IconData _noticeIcon(String code) {
    switch (code) {
      case 'network':
        return Icons.wifi_off_rounded;
      case 'daily_limit':
        return Icons.schedule_rounded;
      case 'unknown':
      case 'blocked':
      case 'consent_required':
        return Icons.error_outline_rounded;
      case 'too_long':
      case 'too_many_lines':
      case 'too_short':
      case 'empty':
        return Icons.edit_note_rounded;
      default:
        return Icons.shield_outlined; // privacy: phone · link · e-mail · handle · name · language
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
      if (!_reduceMotion) _shake.forward(from: 0);
      return;
    }
    _ctrl.clear();
    _liveIssue = null;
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

  // ───────────────────────────────────────────────────────────── helpers
  String _fmtLeft(PostStrings s, Duration d) {
    final h = d.inHours;
    final m = d.inMinutes % 60;
    if (h <= 0) return '${math.max(1, m)} ${s.t('unit_m')}';
    return m == 0
        ? '$h ${s.t('unit_h')}'
        : '$h ${s.t('unit_h')} $m ${s.t('unit_m')}';
  }

  String _clock(DateTime d) => MaterialLocalizations.of(context).formatTimeOfDay(
    TimeOfDay.fromDateTime(d),
    alwaysUse24HourFormat: MediaQuery.alwaysUse24HourFormatOf(context),
  );

  Future<void> _showRules(PostStrings s) {
    return showModalBottomSheet<void>(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (ctx) {
        final t = PostTheme.of(ctx);
        Widget rule(IconData icon, String text) => Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: t.primary.withValues(alpha: t.dark ? 0.22 : 0.12),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 19, color: t.accent),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  text,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w700,
                    color: t.text,
                  ),
                ),
              ),
            ],
          ),
        );
        return Directionality(
          textDirection: s.isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: MediaQuery.withClampedTextScaling(
            minScaleFactor: 1,
            maxScaleFactor: 1.3,
            child: PostSheet(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Text(
                      s.t('rules_title'),
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w900,
                        color: t.text,
                      ),
                    ),
                  ),
                  rule(Icons.person_off_rounded, s.t('rule_1')),
                  rule(Icons.phone_disabled_rounded, s.t('rule_2')),
                  rule(Icons.link_off_rounded, s.t('rule_3')),
                  rule(Icons.favorite_border_rounded, s.t('rule_4')),
                  const SizedBox(height: 2),
                  Text(
                    s.t('disclaimer'),
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.5,
                      color: t.textSoft,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  // ───────────────────────────────────────────────────────────── build
  @override
  Widget build(BuildContext context) {
    final s = PostStrings.of(context);
    return Directionality(
      textDirection: s.isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: MediaQuery.withClampedTextScaling(
        minScaleFactor: 1,
        maxScaleFactor: 1.3,
        child: Scaffold(
          backgroundColor: Colors.black,
          resizeToAvoidBottomInset: true,
          body: Stack(
            children: [
              // the moving skyline repaints on its own layer: typing never repaints it and it never repaints the form
              RepaintBoundary(
                child: AnimatedBuilder(
                  animation: _bg,
                  builder: (_, __) => SizedBox.expand(
                    child: CustomPaint(
                      painter: PostCityPainter(
                        sky: _sky,
                        scroll: _bg.value * 360,
                        time: _bg.value * 60,
                        ledge: 0,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.34),
                        Colors.transparent,
                        Colors.black.withValues(alpha: 0.40),
                      ],
                      stops: const [0, 0.42, 1],
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: ListenableBuilder(
                  listenable: store,
                  builder: (context, _) => _content(context, s),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _content(BuildContext context, PostStrings s) {
    final name = store.birdName;
    final compose = store.canSendToday;
    return Column(
      children: [
        Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 12, 0),
          child: Row(
            children: [
              PostGlassIconButton(
                icon: PostGlassIconButton.back(context),
                onPressed: () => Navigator.of(context).maybePop(),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  s.t('title', name: name),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.w800,
                    shadows: [Shadow(color: Colors.black54, blurRadius: 10)],
                  ),
                ),
              ),
              PostGlassIconButton(
                tooltip: s.t('set_title', name: name),
                icon: Icons.tune_rounded,
                onPressed: () => showPostSettings(context),
              ),
            ],
          ),
        ),
        Expanded(
          child: SingleChildScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            padding: const EdgeInsetsDirectional.fromSTEB(18, 10, 18, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (store.hasInbox) ...[
                  _inboxBanner(s, name),
                  const SizedBox(height: 16),
                ],
                if (compose) ..._compose(s, name) else _sentCard(s, name),
              ],
            ),
          ),
        ),
        if (compose) _bottomBar(s, name),
      ],
    );
  }

  // ───────────────────────────────────────────────────────────── inbox banner
  Widget _inboxBanner(PostStrings s, String name) {
    final t = PostTheme.of(context);
    return Semantics(
      button: true,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(24),
          onTap: _openLetter,
          child: Ink(
            padding: const EdgeInsetsDirectional.fromSTEB(10, 8, 12, 8),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: AlignmentDirectional.centerStart,
                end: AlignmentDirectional.centerEnd,
                colors: [t.primary, t.primaryDeep],
              ),
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: t.primary.withValues(alpha: 0.45),
                  blurRadius: 18,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Row(
              children: [
                const SizedBox(
                  width: 60,
                  height: 60,
                  child: PostBirdLive(
                    size: 60,
                    holdScroll: true,
                    eyes: PostEyes.happy,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    s.t('inbox_banner'),
                    style: TextStyle(
                      color: t.onPrimary,
                      fontWeight: FontWeight.w700,
                      fontSize: 14,
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 112),
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: t.onPrimary,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        s.t('inbox_open'),
                        maxLines: 1,
                        softWrap: false,
                        style: TextStyle(
                          color: t.primary,
                          fontWeight: FontWeight.w800,
                          fontSize: 13,
                        ),
                      ),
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

  // ───────────────────────────────────────────────────────────── compose
  List<Widget> _compose(PostStrings s, String name) {
    final t = PostTheme.of(context);
    final uiDir = s.isRtl ? TextDirection.rtl : TextDirection.ltr;
    final text = _ctrl.text;
    final len = text.runes.length;
    final over = len > PostConfig.maxChars;
    final fieldDir = _dirOf(text, uiDir);
    final progress = (len / PostConfig.maxChars).clamp(0.0, 1.0).toDouble();
    final nearEnd = progress >= 0.9 && !over;
    return [
      PostGlass(
        radius: 18,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
        opacity: 0.30,
        child: Text(
          s.t('sub', name: name),
          textAlign: TextAlign.center,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 14,
            height: 1.55,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      const SizedBox(height: 8),
      AnimatedBuilder(
        animation: _shake,
        builder: (_, child) => Transform.translate(
          offset: Offset(
            math.sin(_shake.value * math.pi * 6) * 9 * (1 - _shake.value),
            0,
          ),
          child: child,
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 82),
              child: PostPaper(
                padding: const EdgeInsetsDirectional.fromSTEB(20, 16, 20, 8),
                child: Column(
                  children: [
                    CustomPaint(
                      painter: _RulesPainter(36, t.line),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(minHeight: 36.0 * 6),
                        child: TextField(
                          controller: _ctrl,
                          focusNode: _focus,
                          minLines: 6,
                          maxLines: PostConfig.maxLines + 2,
                          textDirection: fieldDir,
                          textAlign: TextAlign.start,
                          textCapitalization: TextCapitalization.sentences,
                          keyboardType: TextInputType.multiline,
                          onChanged: _onChanged,
                          style: TextStyle(
                            fontFamily: 'Amiri',
                            fontSize: 19,
                            height: 36 / 19,
                            color: t.ink,
                          ),
                          strutStyle: const StrutStyle(
                            fontFamily: 'Amiri',
                            fontSize: 19,
                            height: 36 / 19,
                            forceStrutHeight: true,
                          ),
                          cursorColor: t.accent,
                          decoration: InputDecoration(
                            isCollapsed: true,
                            border: InputBorder.none,
                            hintText: s.t('hint'),
                            hintTextDirection: uiDir,
                            hintStyle: TextStyle(
                              fontFamily: 'Amiri',
                              fontSize: 19,
                              height: 36 / 19,
                              color: t.ink.withValues(alpha: 0.38),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Flexible(
                          child: _RulesChip(
                            label: s.t('rules_chip'),
                            color: t.inkSoft,
                            onTap: () => _showRules(s),
                          ),
                        ),
                        const SizedBox(width: 8),
                        SizedBox(
                          width: 18,
                          height: 18,
                          child: TweenAnimationBuilder<double>(
                            tween: Tween(end: progress),
                            duration: const Duration(milliseconds: 220),
                            builder: (_, v, __) => CircularProgressIndicator(
                              value: v,
                              strokeWidth: 2.4,
                              backgroundColor: t.ink.withValues(alpha: 0.12),
                              color: over
                                  ? t.error
                                  : (nearEnd ? PostColors.goldDeep : t.accent),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        Text(
                          '$len/${PostConfig.maxChars}',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w700,
                            color: over ? t.error : t.inkSoft,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            // Bushra perched on the paper's edge
            PositionedDirectional(
              top: 0,
              end: 22,
              child: PostBirdLive(
                size: 92,
                eyes: _focus.hasFocus && len > 0 ? PostEyes.happy : null,
              ),
            ),
            // inkwell on the paper's corner
            PositionedDirectional(
              top: 82 - 36,
              start: 16,
              child: const SizedBox(
                width: 30,
                height: 36,
                child: CustomPaint(painter: PostInkwellPainter()),
              ),
            ),
          ],
        ),
      ),
      _notice(s, len),
      _suggestions(s, name, len == 0),
    ];
  }

  /// One message at a time: the answer to the last send attempt, else the live privacy guard, else a nudge.
  Widget _notice(PostStrings s, int len) {
    Widget? child;
    String key = 'none';
    if (_error != null) {
      key = 'e:$_error';
      child = PostNotice(
        icon: _noticeIcon(_error!),
        text: _errText(s, _error!),
        tone: PostNoticeTone.error,
      );
    } else if (_liveIssue != null) {
      key = 'l:$_liveIssue';
      child = PostNotice(
        icon: _noticeIcon(_liveIssue!),
        text: _errText(s, _liveIssue!),
        tone: PostNoticeTone.warn,
      );
    } else if (len > 0 && len < PostConfig.minChars) {
      key = 'short';
      child = Center(
        child: Text(
          s.t('live_short'),
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.9),
            fontSize: 12.5,
            fontWeight: FontWeight.w600,
            shadows: const [Shadow(color: Colors.black54, blurRadius: 8)],
          ),
        ),
      );
    }
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      alignment: Alignment.topCenter,
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 200),
        child: child == null
            ? const SizedBox(key: ValueKey('none'), width: double.infinity)
            : Padding(
                key: ValueKey(key),
                padding: const EdgeInsets.only(top: 12),
                child: child,
              ),
      ),
    );
  }

  /// Du'a starters on a blank page – a horizontal strip, so it never pushes the paper off the screen.
  Widget _suggestions(PostStrings s, String name, bool show) {
    final items = [for (var i = 1; i <= 5; i++) s.t('sugg_$i', name: name)];
    final maxW = math.min(280.0, MediaQuery.sizeOf(context).width - 72);
    return AnimatedSize(
      duration: const Duration(milliseconds: 250),
      alignment: Alignment.topCenter,
      child: !show
          ? const SizedBox(width: double.infinity)
          : Padding(
              padding: const EdgeInsets.only(top: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const Icon(
                        Icons.lightbulb_outline_rounded,
                        size: 16,
                        color: PostColors.gold,
                      ),
                      const SizedBox(width: 6),
                      Text(
                        s.t('sugg_title'),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w700,
                          shadows: [Shadow(color: Colors.black54, blurRadius: 8)],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    height: 42,
                    child: ListView.separated(
                      scrollDirection: Axis.horizontal,
                      clipBehavior: Clip.none,
                      itemCount: items.length,
                      separatorBuilder: (_, __) => const SizedBox(width: 8),
                      itemBuilder: (_, i) => PostChip(
                        label: items[i],
                        maxWidth: maxW,
                        onTap: () => _useSuggestion(items[i]),
                      ),
                    ),
                  ),
                ],
              ),
            ),
    );
  }

  /// Pinned under the form, above the keyboard. Wakes up only when the letter is long enough.
  Widget _bottomBar(PostStrings s, String name) {
    final keyboardOpen = MediaQuery.viewInsetsOf(context).bottom > 0;
    final len = PostCheck.clean(_ctrl.text).runes.length;
    final ready = len >= PostConfig.minChars && len <= PostConfig.maxChars;
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(14, 6, 14, 12),
      child: PostGlass(
        radius: 32,
        opacity: 0.40,
        padding: const EdgeInsets.fromLTRB(10, 10, 10, 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            PostGoldButton(
              label: s.t('send', name: name),
              icon: Icons.send_rounded,
              loading: store.busy,
              onPressed: ready && !store.busy ? _send : null,
            ),
            // the small responsibility notice stays visible, but steps aside while the keyboard is up
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              alignment: Alignment.topCenter,
              child: keyboardOpen
                  ? const SizedBox(width: double.infinity)
                  : Padding(
                      padding: const EdgeInsets.fromLTRB(8, 10, 8, 2),
                      child: Text(
                        s.t('disclaimer'),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.86),
                          fontSize: 11,
                          height: 1.5,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }

  // ───────────────────────────────────────────────────────────── already sent today
  Widget _sentCard(PostStrings s, String name) {
    final t = PostTheme.of(context);
    if (store.blocked) return _blockedCard(s, t);
    final o = store.outbox;
    String status;
    String? detail;
    String? eta;
    var flying = false;
    var step = -1; // 0 on its way · 1 delivered · 2 read · -1 no tracker (expired / removed)
    var bad = false;
    if (o == null) {
      status = s.t('sent_title');
      step = 0;
    } else if (store.isFlying) {
      flying = true;
      step = 0;
      status = s.t('st_flying', name: name);
      detail = s.t('st_flying_min', min: store.flightMinutesLeft);
      final r = o.returnAt;
      if (r != null) eta = s.t('st_eta', v: _clock(r));
    } else {
      switch (o.status) {
        case 'delivered':
          status = s.t('st_delivered');
          step = 1;
        case 'read':
          status = s.t('st_read');
          step = 2;
        case 'expired':
          status = s.t('st_expired');
          bad = true;
        case 'waiting':
          status = s.t('st_waiting', name: name);
          step = 0;
        case 'removed':
          status = s.t('st_removed');
          bad = true;
        default:
          status = s.t('st_back_waiting', name: name);
          step = 0;
      }
    }
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: PostPaper(
        padding: const EdgeInsetsDirectional.fromSTEB(22, 18, 22, 20),
        child: Column(
          children: [
            SizedBox(
              height: 112,
              child: PostBirdLive(
                size: 108,
                flying: flying,
                holdScroll: flying,
                eyes: flying ? null : PostEyes.happy,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              s.t('sent_title'),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.w800,
                color: t.ink,
              ),
            ),
            const SizedBox(height: 16),
            if (step >= 0) ...[
              _Tracker(
                step: step,
                t: t,
                labels: [
                  s.t('step_sent'),
                  s.t('step_delivered'),
                  s.t('step_read'),
                ],
              ),
              const SizedBox(height: 16),
            ],
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
              decoration: BoxDecoration(
                color: bad
                    ? t.error.withValues(alpha: 0.14)
                    : PostColors.gold.withValues(alpha: t.dark ? 0.18 : 0.22),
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
                      color: t.ink,
                      height: 1.45,
                    ),
                  ),
                  if (detail != null) ...[
                    const SizedBox(height: 4),
                    Text(
                      detail,
                      style: TextStyle(fontSize: 12.5, color: t.inkSoft),
                    ),
                  ],
                  if (flying) ...[
                    const SizedBox(height: 10),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: TweenAnimationBuilder<double>(
                        tween: Tween(end: store.flightProgress),
                        duration: const Duration(milliseconds: 600),
                        curve: Curves.easeOut,
                        builder: (_, v, __) => LinearProgressIndicator(
                          value: v,
                          minHeight: 6,
                          backgroundColor: t.ink.withValues(alpha: 0.12),
                          color: t.accent,
                        ),
                      ),
                    ),
                  ],
                  if (eta != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      eta,
                      style: TextStyle(fontSize: 12, color: t.inkSoft),
                    ),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 14),
            Text(
              s.t('next_in', v: _fmtLeft(s, store.timeUntilNextSend)),
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12.5, color: t.inkSoft, height: 1.45),
            ),
            if (store.sentCount > 0) ...[
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.favorite_rounded, size: 14, color: t.accent),
                  const SizedBox(width: 6),
                  Text(
                    s.t('sent_count', n: store.sentCount),
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                      color: t.inkSoft,
                    ),
                  ),
                ],
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Sending was switched off for this person: say so (it used to read "your letter is on its way").
  Widget _blockedCard(PostStrings s, PostTheme t) {
    return Padding(
      padding: const EdgeInsets.only(top: 20),
      child: PostPaper(
        padding: const EdgeInsetsDirectional.fromSTEB(22, 22, 22, 24),
        child: Column(
          children: [
            const SizedBox(
              height: 92,
              child: PostBirdLive(size: 88, eyes: PostEyes.closed),
            ),
            const SizedBox(height: 10),
            Text(
              s.t('err_blocked'),
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w700,
                color: t.ink,
                height: 1.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Small "what is not allowed?" link on the paper. (A [GestureDetector] on purpose: ink would be hidden by the paper.)
class _RulesChip extends StatelessWidget {
  const _RulesChip({
    required this.label,
    required this.color,
    required this.onTap,
  });
  final String label;
  final Color color;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: label,
      excludeSemantics: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 40),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.info_outline_rounded, size: 16, color: color),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: color,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// sent → delivered → read, with a caption under every step. The row mirrors by itself in RTL.
class _Tracker extends StatelessWidget {
  const _Tracker({required this.step, required this.t, required this.labels});
  final int step;
  final PostTheme t;
  final List<String> labels;

  @override
  Widget build(BuildContext context) {
    const icons = [
      Icons.flight_takeoff_rounded,
      Icons.mark_email_unread_rounded,
      Icons.done_all_rounded,
    ];
    Widget node(int i) {
      final on = i <= step;
      final current = i == step;
      return SizedBox(
        width: 74,
        child: Column(
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              width: 38,
              height: 38,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: on ? t.accent : t.ink.withValues(alpha: 0.08),
                border: Border.all(
                  color: on ? t.accent : t.ink.withValues(alpha: 0.18),
                ),
                boxShadow: current
                    ? [
                        BoxShadow(
                          color: t.accent.withValues(alpha: 0.35),
                          blurRadius: 10,
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
              ),
              child: Icon(
                icons[i],
                size: 19,
                color: on
                    ? (t.dark ? PostColors.ink : Colors.white)
                    : t.ink.withValues(alpha: 0.4),
              ),
            ),
            const SizedBox(height: 6),
            FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                labels[i],
                maxLines: 1,
                softWrap: false,
                style: TextStyle(
                  fontSize: 11.5,
                  fontWeight: current ? FontWeight.w800 : FontWeight.w600,
                  color: on ? t.ink : t.inkSoft,
                ),
              ),
            ),
          ],
        ),
      );
    }

    Widget bar(int i) => Expanded(
      child: SizedBox(
        height: 38,
        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            height: 3,
            margin: const EdgeInsets.symmetric(horizontal: 2),
            decoration: BoxDecoration(
              color: i < step ? t.accent : t.ink.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
        ),
      ),
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [node(0), bar(0), node(1), bar(1), node(2)],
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
    useSafeArea: true,
    backgroundColor: Colors.transparent,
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
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text(s.t('err_network'))));
    }
    Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    final s = PostStrings.of(context);
    final t = PostTheme.of(context);
    final name = PostStore.instance.birdName;
    Widget point(IconData icon, String text) => Padding(
      padding: const EdgeInsets.only(bottom: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: t.primary.withValues(alpha: t.dark ? 0.22 : 0.12),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 19, color: t.accent),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 13.5,
                  height: 1.55,
                  color: t.text,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
        ],
      ),
    );

    return Directionality(
      textDirection: s.isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: MediaQuery.withClampedTextScaling(
        minScaleFactor: 1,
        maxScaleFactor: 1.3,
        child: PostSheet(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Center(
                child: SizedBox(
                  width: 84,
                  height: 84,
                  child: PostBirdLive(size: 84, holdScroll: true),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                s.t('on_title', name: name),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                  color: t.text,
                ),
              ),
              const SizedBox(height: 18),
              point(Icons.edit_note_rounded, s.t('on_p1', name: name)),
              point(Icons.mark_email_unread_rounded, s.t('on_p2')),
              point(Icons.lock_outline_rounded, s.t('on_p3')),
              Container(
                margin: const EdgeInsets.only(top: 2, bottom: 8),
                child: PostCard(
                  child: SwitchListTile(
                    value: _receive,
                    onChanged: _busy ? null : (v) => setState(() => _receive = v),
                    title: Text(
                      s.t('on_receive'),
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.w700,
                        color: t.text,
                      ),
                    ),
                  ),
                ),
              ),
              // the consent screen links to the privacy page (before, it was only reachable from the settings)
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton.icon(
                  onPressed: _busy
                      ? null
                      : () => Navigator.of(context).push(
                          MaterialPageRoute(builder: (_) => PrivacyScreen()),
                        ),
                  icon: Icon(Icons.privacy_tip_outlined, size: 18, color: t.accent),
                  label: Text(
                    s.t('set_privacy'),
                    style: TextStyle(
                      color: t.accent,
                      fontWeight: FontWeight.w700,
                      fontSize: 13,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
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
                  style: TextStyle(
                    color: t.textSoft,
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
    useSafeArea: true,
    builder: (_) => const _SettingsSheet(),
  );
}

class _SettingsSheet extends StatelessWidget {
  const _SettingsSheet();

  @override
  Widget build(BuildContext context) {
    final s = PostStrings.of(context);
    final t = PostTheme.of(context);
    final store = PostStore.instance;
    return Directionality(
      textDirection: s.isRtl ? TextDirection.rtl : TextDirection.ltr,
      child: MediaQuery.withClampedTextScaling(
        minScaleFactor: 1,
        maxScaleFactor: 1.3,
        child: PostSheet(
          child: ListenableBuilder(
            listenable: store,
            builder: (context, _) => Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  children: [
                    const SizedBox(
                      width: 52,
                      height: 52,
                      child: PostBirdLive(size: 52),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            s.t('set_title', name: store.birdName),
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w900,
                              color: t.text,
                            ),
                          ),
                          if (store.sentCount > 0) ...[
                            const SizedBox(height: 2),
                            Text(
                              s.t('sent_count', n: store.sentCount),
                              style: TextStyle(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w600,
                                color: t.textSoft,
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                PostCard(
                  child: SwitchListTile(
                    value: store.receive,
                    onChanged: (v) => store.setReceive(v),
                    title: Text(
                      s.t('set_receive'),
                      style: TextStyle(
                        fontWeight: FontWeight.w800,
                        color: t.text,
                      ),
                    ),
                    subtitle: Text(
                      s.t('set_receive_sub'),
                      style: TextStyle(color: t.textSoft, fontSize: 12.5),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  leading: Icon(Icons.privacy_tip_outlined, color: t.accent),
                  title: Text(
                    s.t('set_privacy'),
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: t.text,
                    ),
                  ),
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(
                      context,
                    ).push(MaterialPageRoute(builder: (_) => PrivacyScreen()));
                  },
                ),
                ListTile(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  leading: Icon(Icons.delete_outline_rounded, color: t.error),
                  title: Text(
                    s.t('set_delete'),
                    style: TextStyle(
                      fontWeight: FontWeight.w700,
                      color: t.error,
                    ),
                  ),
                  onTap: () async {
                    final ok = await showDialog<bool>(
                      context: context,
                      builder: (ctx) => Directionality(
                        textDirection:
                            s.isRtl ? TextDirection.rtl : TextDirection.ltr,
                        child: AlertDialog(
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
                                style: TextStyle(color: t.error),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                    if (ok != true || !context.mounted) return;
                    final done = await store.deleteMyData();
                    if (!context.mounted) return;
                    Navigator.of(context).pop();
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text(
                          done ? s.t('set_delete_done') : s.t('err_network'),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
