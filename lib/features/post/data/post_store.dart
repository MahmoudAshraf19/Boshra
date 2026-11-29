import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../tracker/presentation/widgets/bushra_bird.dart' show BushraPrefs;
import 'post_backend.dart';
import 'post_check.dart';
import 'post_models.dart';
import 'post_push.dart';
import 'post_strings.dart';

/// State of Bushra's Post. Works offline: everything the UI needs is mirrored in SharedPreferences,
/// the server is only asked to sync (on start, on resume, after a push).
class PostStore extends ChangeNotifier with WidgetsBindingObserver {
  PostStore._();
  static final PostStore instance = PostStore._();

  static const _kConsent = 'post_consent_v1';
  static const _kReceive = 'post_receive_v1';
  static const _kSentDay = 'post_sent_day_v1';
  static const _kSentCount = 'post_sent_count_v1';
  static const _kOutbox = 'post_outbox_v1';
  static const _kInbox = 'post_inbox_v1';
  static const _kPendingRead = 'post_pending_read_v1';
  static const _kRegSig = 'post_reg_sig_v1';
  static const _kRegAt = 'post_reg_at_v1';
  static const _kLang = 'post_lang_v1';
  static const _kDraft = 'post_draft_v1';

  bool _inited = false;
  SharedPreferences? _p;

  bool consent = false;
  bool receive = false;
  PostInbox? inbox;
  PostOutbox? outbox;
  int sentCount = 0;
  String birdName = 'Boshra';
  bool busy = false;

  /// Unsent text of the letter being written (kept on this device only, so leaving the screen never loses it).
  String draft = '';
  Timer? _draftTimer;

  /// Language the person uses INSIDE the app (not the phone's). Notifications follow it.
  String? _appLang;
  String get lang => _lang();

  String? _sentDay;
  bool _serverCanSend = true;
  bool _blocked = false;
  DateTime? _lastRefresh;
  Timer? _flightTimer;

  // ------------------------------------------------------------------ derived
  bool get hasInbox => inbox != null;

  bool get isFlying {
    final o = outbox;
    final r = o?.returnAt;
    return o != null &&
        o.status == 'flying' &&
        r != null &&
        DateTime.now().isBefore(r);
  }

  int get flightMinutesLeft {
    final r = outbox?.returnAt;
    if (r == null) return 0;
    final s = r.difference(DateTime.now()).inSeconds;
    return s <= 0 ? 0 : (s / 60).ceil();
  }

  bool get canSendToday =>
      !_blocked && _serverCanSend && _sentDay != _todayKey();

  /// The server stopped this person from sending (so the screen can say so instead of "sent today").
  bool get blocked => _blocked;

  /// 0‥1 – how far the bird is on its way back, from the real departure time when we know it.
  double get flightProgress {
    final o = outbox;
    final r = o?.returnAt;
    if (o == null || r == null) return 0.06;
    final sent = o.sentAt;
    final totalS = sent != null && r.isAfter(sent)
        ? r.difference(sent).inSeconds
        : PostConfig.fallbackFlightMinutes * 60;
    final leftS = r.difference(DateTime.now()).inSeconds.clamp(0, totalS);
    return (1 - leftS / totalS).clamp(0.06, 0.96).toDouble();
  }

  /// Time until the next letter can be written (the local day changes at midnight).
  Duration get timeUntilNextSend {
    final n = DateTime.now();
    final d = DateTime(n.year, n.month, n.day + 1).difference(n);
    return d.isNegative ? Duration.zero : d;
  }

  static String _todayKey() {
    final n = DateTime.now();
    return '${n.year}-${n.month.toString().padLeft(2, '0')}-${n.day.toString().padLeft(2, '0')}';
  }

  // ------------------------------------------------------------------ lifecycle
  Future<void> init() async {
    if (_inited) return;
    _inited = true;
    final p = _p = await SharedPreferences.getInstance();
    consent = p.getBool(_kConsent) ?? false;
    receive = p.getBool(_kReceive) ?? false;
    _sentDay = p.getString(_kSentDay);
    sentCount = p.getInt(_kSentCount) ?? 0;
    _appLang = p.getString(_kLang);
    draft = p.getString(_kDraft) ?? '';
    outbox = _decode(p.getString(_kOutbox), PostOutbox.fromJson);
    inbox = _decode(p.getString(_kInbox), PostInbox.fromJson);
    birdName = await BushraPrefs.nameFor(_lang());
    WidgetsBinding.instance.addObserver(this);
    _scheduleFlightTimer();
    notifyListeners();
    if (consent) unawaited(_bootstrap());
  }

  String _lang() => PostStrings.normalize(
    _appLang ?? WidgetsBinding.instance.platformDispatcher.locale.languageCode,
  );

  /// Called from the screens with the app's current locale. Saves it and, when it changed,
  /// tells the server so that push notifications come in the right language. Never notifies listeners
  /// (safe to call from build).
  Future<void> syncLang(String code) async {
    final l = PostStrings.normalize(code);
    if (_appLang == l) return;
    _appLang = l;
    final p = _p ??= await SharedPreferences.getInstance();
    await p.setString(_kLang, l);
    if (consent) unawaited(_bootstrap()); // signature contains the language → re-registers
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && consent) unawaited(refresh());
  }

  T? _decode<T>(String? raw, T? Function(Object?) from) {
    if (raw == null) return null;
    try {
      return from(jsonDecode(raw));
    } catch (_) {
      return null;
    }
  }

  Future<void> _bootstrap() async {
    debugPrint('[BushraPost] _bootstrap: consent=$consent receive=$receive');
    if (!await PostBackend.ensureReady()) {
      debugPrint('[BushraPost] _bootstrap: ensureReady=false');
      return;
    }
    final p = _p ??= await SharedPreferences.getInstance();
    final lang = _lang();
    final sig = '$consent|$receive|$lang|${PostBackend.tzOffsetMinutes}';
    final lastAt = p.getInt(_kRegAt) ?? 0;
    final ageMs = DateTime.now().millisecondsSinceEpoch - lastAt;
    if (p.getString(_kRegSig) != sig || ageMs > 7 * 24 * 3600 * 1000) {
      try {
        await PostBackend.register(
          consent: consent,
          receive: receive,
          lang: lang,
        );
        await p.setString(_kRegSig, sig);
        await p.setInt(_kRegAt, DateTime.now().millisecondsSinceEpoch);
      } catch (e) {
        debugPrint('[BushraPost] _bootstrap: register failed: $e');
      }
    }
    PostPush.start();
    await _flushPendingRead();
    await refresh();
  }

  // ------------------------------------------------------------------ consent / settings
  /// First-run agreement. [receive] = the user also wants to RECEIVE letters.
  Future<bool> acceptConsent({required bool receiveLetters}) async {
    debugPrint('[BushraPost] acceptConsent: receiveLetters=$receiveLetters');
    final p = _p ??= await SharedPreferences.getInstance();
    consent = true;
    receive = receiveLetters;
    await p.setBool(_kConsent, true);
    await p.setBool(_kReceive, receive);
    notifyListeners();
    if (!await PostBackend.ensureReady()) {
      debugPrint('[BushraPost] acceptConsent: ensureReady=false');
      return false;
    }
    if (receive) await PostPush.requestPermission();
    try {
      await PostBackend.register(
        consent: true,
        receive: receive,
        lang: _lang(),
      );
    } catch (e) {
      debugPrint('[BushraPost] acceptConsent: register failed: $e');
      return false;
    }
    PostPush.start();
    await refresh(force: true);
    debugPrint('[BushraPost] acceptConsent: OK');
    return true;
  }

  Future<void> setReceive(bool v) async {
    receive = v;
    await (_p ??= await SharedPreferences.getInstance()).setBool(_kReceive, v);
    notifyListeners();
    if (!consent) return;
    if (v) await PostPush.requestPermission();
    if (await PostBackend.ensureReady()) {
      try {
        await PostBackend.register(consent: true, receive: v, lang: _lang());
      } catch (_) {}
      if (v) unawaited(refresh(force: true)); // available now → the oldest waiting letter may be handed over
    }
  }

  Future<void> onTokenRefresh(String token) async {
    if (!consent || !receive) return;
    try {
      await PostBackend.register(
        consent: true,
        receive: true,
        lang: _lang(),
        token: token,
      );
    } catch (_) {}
  }

  /// Wipes my data on the server and on this device.
  Future<bool> deleteMyData() async {
    try {
      if (!await PostBackend.ensureReady()) return false;
      await PostBackend.deleteMe();
    } catch (_) {
      return false;
    }
    final p = _p ??= await SharedPreferences.getInstance();
    for (final k in [
      _kConsent,
      _kReceive,
      _kSentDay,
      _kSentCount,
      _kOutbox,
      _kInbox,
      _kPendingRead,
      _kRegSig,
      _kRegAt,
      _kDraft,
    ]) {
      await p.remove(k);
    }
    PostPush.stop();
    _draftTimer?.cancel();
    draft = '';
    _blocked = false;
    _lastRefresh = null;
    consent = false;
    receive = false;
    inbox = null;
    outbox = null;
    sentCount = 0;
    _sentDay = null;
    _serverCanSend = true;
    _flightTimer?.cancel();
    notifyListeners();
    return true;
  }

  // ------------------------------------------------------------------ draft
  /// Remembers what is being typed (debounced; [now] writes immediately, e.g. when the screen closes).
  void saveDraft(String text, {bool now = false}) {
    draft = text;
    _draftTimer?.cancel();
    Future<void> write() async {
      final p = _p ??= await SharedPreferences.getInstance();
      if (text.trim().isEmpty) {
        await p.remove(_kDraft);
      } else {
        await p.setString(_kDraft, text);
      }
    }

    if (now) {
      unawaited(write());
    } else {
      _draftTimer = Timer(const Duration(milliseconds: 600), () => unawaited(write()));
    }
  }

  Future<void> clearDraft() async {
    _draftTimer?.cancel();
    draft = '';
    final p = _p ??= await SharedPreferences.getInstance();
    await p.remove(_kDraft);
  }

  // ------------------------------------------------------------------ sync
  Future<void> refresh({bool force = false}) async {
    if (!consent) return;
    final now = DateTime.now();
    if (!force &&
        _lastRefresh != null &&
        now.difference(_lastRefresh!).inMinutes < 5)
      return;
    _lastRefresh = now;
    try {
      if (!await PostBackend.ensureReady()) return;
      final r = await PostBackend.status();
      final p = _p ??= await SharedPreferences.getInstance();

      final i = PostInbox.fromJson(r['inbox']);
      inbox = i;
      await (i == null
          ? p.remove(_kInbox)
          : p.setString(_kInbox, jsonEncode(i.toJson())));

      var o = PostOutbox.fromJson(r['outbox']);
      if (o != null) {
        if (o.sentAt == null && outbox?.id == o.id) {
          o = o.copyWith(sentAt: outbox?.sentAt);
        }
        outbox = o;
        await p.setString(_kOutbox, jsonEncode(o.toJson()));
      }
      _serverCanSend = r['canSend'] != false;
      _blocked = r['blocked'] == true;
      if (r['receive'] is bool) {
        receive = r['receive'] as bool;
        await p.setBool(_kReceive, receive);
      }
      _scheduleFlightTimer();
      notifyListeners();
      debugPrint(
        '[BushraPost] refresh OK: inbox=${inbox != null} outbox=${outbox?.status} '
        'canSend=$_serverCanSend blocked=$_blocked receive=$receive',
      );
    } catch (e) {
      debugPrint('[BushraPost] refresh failed: $e');
      // offline → keep what we have
    }
  }

  void _scheduleFlightTimer() {
    _flightTimer?.cancel();
    final r = outbox?.returnAt;
    if (outbox?.status != 'flying' || r == null) return;
    final wait = r.difference(DateTime.now());
    if (wait.isNegative) return;
    _flightTimer = Timer(wait + const Duration(seconds: 2), () {
      notifyListeners();
      unawaited(refresh(force: true));
    });
  }

  // ------------------------------------------------------------------ send
  Future<PostSendOutcome> send(String raw) async {
    final pre = PostCheck.check(raw);
    if (pre != null) {
      debugPrint('[BushraPost] send: local check rejected code=$pre');
      return PostSendOutcome.fail(pre);
    }
    if (!consent) {
      debugPrint('[BushraPost] send: blocked (consent=false)');
      return const PostSendOutcome.fail('consent_required');
    }
    if (!canSendToday) {
      debugPrint('[BushraPost] send: blocked (daily_limit/blocked)');
      return const PostSendOutcome.fail('daily_limit');
    }
    busy = true;
    notifyListeners();
    try {
      if (!await PostBackend.ensureReady()) {
        debugPrint('[BushraPost] send: ensureReady=false -> network');
        return const PostSendOutcome.fail('network');
      }
      final r = await PostBackend.send(PostCheck.clean(raw), _lang());
      final id = r['letterId'] as String?;
      final retMs = (r['returnAtMs'] as num?)?.toInt();
      if (id == null || retMs == null) {
        debugPrint('[BushraPost] send: invalid response r=$r');
        return const PostSendOutcome.fail('unknown');
      }
      final returnAt = DateTime.fromMillisecondsSinceEpoch(retMs);
      outbox = PostOutbox(
        id: id,
        status: 'flying',
        returnAt: returnAt,
        sentAt: DateTime.now(),
      );
      await clearDraft();
      _sentDay = _todayKey();
      sentCount += 1;
      final p = _p ??= await SharedPreferences.getInstance();
      await p.setString(_kOutbox, jsonEncode(outbox!.toJson()));
      await p.setString(_kSentDay, _sentDay!);
      await p.setInt(_kSentCount, sentCount);
      _scheduleFlightTimer();
      debugPrint('[BushraPost] send OK: id=$id returnAt=$returnAt');
      return PostSendOutcome.ok(returnAt);
    } on PostException catch (e) {
      debugPrint('[BushraPost] send PostException: code=${e.code}');
      if (e.code == 'daily_limit') {
        _serverCanSend = false;
      }
      return PostSendOutcome.fail(e.code);
    } catch (e, s) {
      debugPrint('[BushraPost] send ERROR: $e\n$s');
      return const PostSendOutcome.fail('unknown');
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  // ------------------------------------------------------------------ receive
  Future<void> markRead() async {
    final i = inbox;
    if (i == null) return;
    inbox = null;
    final p = _p ??= await SharedPreferences.getInstance();
    await p.remove(_kInbox);
    notifyListeners();
    try {
      await PostBackend.read(i.id);
    } catch (_) {
      await p.setString(_kPendingRead, i.id); // retry on next start
    }
  }

  Future<bool> report(String reason) async {
    final i = inbox;
    if (i == null) return false;
    inbox = null;
    final p = _p ??= await SharedPreferences.getInstance();
    await p.remove(_kInbox);
    notifyListeners();
    try {
      await PostBackend.report(i.id, reason);
      return true;
    } catch (_) {
      return false;
    }
  }

  Future<void> _flushPendingRead() async {
    final p = _p ??= await SharedPreferences.getInstance();
    final id = p.getString(_kPendingRead);
    if (id == null) return;
    try {
      await PostBackend.read(id);
      await p.remove(_kPendingRead);
    } catch (_) {}
  }
}
