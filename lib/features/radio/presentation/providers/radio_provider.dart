import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../../../../core/notifications/adhan_banner_controller.dart';
import '../../../../core/services/audio_service.dart';
import '../../../../core/services/radio_player_service.dart';
import '../../../../core/utils/app_logger.dart';
import '../../data/models/radio_model.dart';
import '../../data/radio_prefs.dart';
import '../../data/repositories/radio_repository.dart';

class RadioProvider extends ChangeNotifier with WidgetsBindingObserver {
  final RadioRepository _repository = RadioRepository();
  final RadioPlayerService _playerService = RadioPlayerService();
  final RadioPrefs _prefs = RadioPrefs.instance;

  // ── Stations ──
  List<RadioModel> _radios = [];
  bool _isLoading = false;
  bool _localReady = false;
  Future<void>? _localLoad;
  bool _refreshing = false;
  DateTime? _lastRemote;
  String? _error;
  RadioModel? _selectedRadio;

  // ── Playback state ──
  String? _playbackError;
  bool _connecting = false;
  int _gen = 0; // latest _play() call wins
  double _volume = 1.0;
  double _fade = 1.0; // 1 → 0 during the sleep fade-out

  // ── Reconnect ──
  /// The user's intent: true from "play" until they pause / the timer ends / another feature
  /// takes the audio. Only then is a dropped stream re-opened automatically.
  bool _wantPlaying = false;
  bool _reconnecting = false;
  int _retry = 0;
  static const int _maxRetries = 6;
  Timer? _retryTimer;
  Timer? _dropCheck;
  Timer? _stallTimer;

  // ── Sleep timer ──
  /// Remaining time for the UI (null = no timer). Separate notifier: ticks every second
  /// without rebuilding every widget that listens to the provider.
  final ValueNotifier<Duration?> sleepRemaining = ValueNotifier<Duration?>(null);
  Duration? _sleepTotal;
  DateTime? _sleepEnd;
  Timer? _sleepTick;

  // ── Adhan ──
  bool _adhanPaused = false;
  Timer? _adhanTimer;
  Timer? _adhanResumeTimer;
  static const Duration _adhanLead = Duration(seconds: 2);
  /// How long the radio stays paused (a full Adhan is about 3–4 minutes).
  static const Duration _adhanHold = Duration(minutes: 3, seconds: 30);

  StreamSubscription<PlayerState>? _stateSub;
  StreamSubscription<PlaybackEvent>? _eventSub;

  RadioProvider() {
    WidgetsBinding.instance.addObserver(this);
    _stateSub = _playerService.player.playerStateStream.listen((s) {
      notifyListeners();
      _onPlayerState(s);
    });
    _eventSub = _playerService.player.playbackEventStream.listen((_) {}, onError: (Object e, StackTrace _) {
      appLog('📻 playback event error: $e');
      if (_wantPlaying && _ownsRadio && !_connecting) _scheduleDropCheck(fromError: true);
    });
    GlobalAudioPlayer.owner.addListener(_onOwnerChanged);
    AdhanBannerController.adhanTimes.addListener(_armAdhan);
    _armAdhan();
  }

  // ───────────────────────── getters ─────────────────────────

  List<RadioModel> get radios => _radios;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get playbackError => _playbackError;
  RadioModel? get selectedRadio => _selectedRadio;
  bool get localReady => _localReady;

  bool get _ownsRadio => GlobalAudioPlayer.isOwnedBy(AudioOwner.radio);
  bool get _canTouchPlayer =>
      GlobalAudioPlayer.owner.value == AudioOwner.radio ||
      GlobalAudioPlayer.owner.value == AudioOwner.none;

  /// True ONLY when Radio owns the shared audio player and is actively playing.
  bool get isPlaying => _ownsRadio && _playerService.player.playing;

  /// True while connecting or buffering a Radio stream.
  bool get isBuffering =>
      _connecting ||
      (_ownsRadio &&
          (_playerService.player.processingState == ProcessingState.loading ||
              _playerService.player.processingState == ProcessingState.buffering));

  /// Trying to bring a dropped stream back.
  bool get reconnecting => _reconnecting;

  /// "Playing" from the user's point of view (also while we are re-connecting).
  bool get isActive => isPlaying || _reconnecting;

  bool get pausedForAdhan => _adhanPaused;

  Stream<bool> get playingStream =>
      _playerService.player.playingStream.map((p) => p && _ownsRadio);

  double get volume => _volume;

  bool get pauseAtAdhan => _prefs.pauseAtAdhan;
  bool get gradualFade => _prefs.gradualFade;
  int get lastSleepMinutes => _prefs.lastSleepMinutes;
  bool get sleepActive => _sleepEnd != null;

  // Favourites / history
  bool isFavorite(RadioModel r) => _prefs.isFavorite(r.key);
  List<RadioModel> get favoriteStations => _resolve(_prefs.favorites);
  List<RadioModel> get recentStations => _resolve(_prefs.recent);

  /// The home-screen shortcut only appears once the user has listened to / saved something.
  bool get hasResume =>
      _localReady && _selectedRadio != null && (_prefs.lastKey != null || _prefs.favorites.isNotEmpty);

  List<RadioModel> _resolve(List<String> keys) {
    final byKey = {for (final r in _radios) r.key: r};
    return [
      for (final k in keys)
        if (byKey[k] != null) byKey[k]!,
    ];
  }

  // ───────────────────────── loading ─────────────────────────

  /// Local list + saved state only (no network). Safe to call from anywhere, any number of times.
  Future<void> ensureLocalLoaded() => _localLoad ??= _doLoadLocal();

  Future<void> _doLoadLocal() async {
    await _prefs.load();
    _volume = _prefs.volume;
    try {
      _radios = await _repository.loadLocal();
    } catch (e) {
      appLog(e);
    }
    _restoreSelection();
    _localReady = true;
    notifyListeners();
  }

  void _restoreSelection() {
    if (_radios.isEmpty || _selectedRadio != null) return;
    final last = _prefs.lastKey;
    _selectedRadio = _radios.where((r) => r.key == last).firstOrNull ?? _radios.first;
  }

  Future<void> loadRadios() async {
    _error = null;
    if (!_localReady) {
      _isLoading = true;
      notifyListeners();
      await ensureLocalLoaded();
      _isLoading = false;
    }
    if (_radios.isEmpty) {
      // Nothing local at all: the network is the only source.
      _isLoading = true;
      notifyListeners();
      await _refreshRemote(force: true);
      _isLoading = false;
      if (_radios.isEmpty) _error = 'load_failed';
      notifyListeners();
      return;
    }
    notifyListeners();
    unawaited(_refreshRemote());
  }

  Future<void> retryLoad() async {
    _radios = [];
    _lastRemote = null;
    await loadRadios();
  }

  /// Updates the local list from the network (at most every 6 hours unless [force]).
  Future<void> _refreshRemote({bool force = false}) async {
    if (_refreshing) return;
    final last = _lastRemote;
    if (!force && last != null && DateTime.now().difference(last) < const Duration(hours: 6)) {
      return;
    }
    _refreshing = true;
    try {
      final merged = await _repository.fetchMerged(_radios);
      if (merged == null || merged.isEmpty) return;
      _lastRemote = DateTime.now();
      _radios = merged;
      final sel = _selectedRadio;
      if (sel == null) {
        _restoreSelection();
      } else {
        // Same station (by URL), possibly with refreshed artwork / backup addresses.
        _selectedRadio = _radios.where((r) => r.key == sel.key).firstOrNull ?? sel;
      }
      notifyListeners();
    } catch (e) {
      appLog('radio refresh failed: $e');
    } finally {
      _refreshing = false;
    }
  }

  // ───────────────────────── selection / favourites ─────────────────────────

  void selectRadio(RadioModel radio) {
    _selectedRadio = radio;
    _playbackError = null;
    notifyListeners();
  }

  Future<void> toggleFavorite(RadioModel radio) async {
    await _prefs.toggleFavorite(radio.key);
    notifyListeners();
  }

  // ───────────────────────── playing ─────────────────────────

  Future<void> playSelectedRadio() async {
    final r = _selectedRadio;
    if (r != null) await _startUserPlay(r);
  }

  Future<void> playSpecificRadio(RadioModel radio) async {
    _selectedRadio = radio;
    await _startUserPlay(radio);
  }

  Future<void> _startUserPlay(RadioModel r) async {
    _cancelAdhanResume();
    _wantPlaying = true;
    _reconnecting = false;
    _retry = 0;
    _retryTimer?.cancel();
    unawaited(_prefs.remember(r.key));
    await _play(r);
  }

  Future<void> _play(RadioModel radio, {bool auto = false}) async {
    final gen = ++_gen;
    _connecting = true;
    if (!auto) _playbackError = null;
    notifyListeners();
    try {
      await _playerService.playRadio(radio, force: auto);
      if (gen != _gen) return;
      _playbackError = null;
      _reconnecting = false;
      _retry = 0;
      _retryTimer?.cancel();
      _applyVolume();
    } on RadioPlaybackException catch (e) {
      if (gen != _gen) return;
      _playbackError = e.kind.name;
      _scheduleReconnect();
    } catch (_) {
      if (gen != _gen) return;
      _playbackError = RadioPlaybackErrorKind.playbackError.name;
      _scheduleReconnect();
    } finally {
      if (gen == _gen) {
        _connecting = false;
        notifyListeners();
        if (_playbackError == null) _onPlayerState(_playerService.player.playerState);
      }
    }
  }

  /// Drops any stream-open that is still in flight (it must not start playing afterwards).
  void _abortPending() {
    _gen++;
    _connecting = false;
    _playerService.cancelPending();
  }

  /// Play / pause (also cancels an ongoing "reconnecting").
  Future<void> togglePlayPause() async {
    _playbackError = null;
    _cancelAdhanResume();
    try {
      if (isActive) {
        _wantPlaying = false;
        _reconnecting = false;
        _retryTimer?.cancel();
        _abortPending();
        await _playerService.pause();
      } else if (_selectedRadio != null) {
        await _startUserPlay(_selectedRadio!);
        return;
      }
    } on RadioPlaybackException catch (e) {
      _playbackError = e.kind.name;
    } catch (_) {
      _playbackError = RadioPlaybackErrorKind.playbackError.name;
    }
    notifyListeners();
  }

  Future<void> nextRadio() => _step(1);
  Future<void> previousRadio() => _step(-1);

  Future<void> _step(int delta) async {
    if (_radios.isEmpty) return;
    final cur = _selectedRadio == null ? -1 : _radios.indexOf(_selectedRadio!);
    final next = cur < 0 ? 0 : (cur + delta) % _radios.length;
    await playSpecificRadio(_radios[next]);
  }

  // ───────────────────────── volume ─────────────────────────

  void setVolume(double value) {
    _volume = value.clamp(0.0, 1.0);
    _applyVolume();
    notifyListeners();
  }

  /// Called when the user lets go of the slider.
  void commitVolume() => unawaited(_prefs.setVolume(_volume));

  void _applyVolume() {
    if (!_ownsRadio) return;
    _playerService.player.setVolume((_volume * _fade).clamp(0.0, 1.0));
  }

  // ───────────────────────── auto-reconnect ─────────────────────────

  void _onPlayerState(PlayerState s) {
    _stallTimer?.cancel();
    _stallTimer = null;
    if (!_ownsRadio || _connecting) return;
    if (s.processingState == ProcessingState.ready) {
      // Paused / resumed from OUTSIDE the app (lock screen, headset button, a call): follow the
      // user, otherwise a later stream hiccup would restart audio that was paused on purpose.
      if (!s.playing && _wantPlaying) {
        _wantPlaying = false;
        _reconnecting = false;
        _retryTimer?.cancel();
      } else if (s.playing && !_wantPlaying && !_adhanPaused) {
        _wantPlaying = true;
      }
      return;
    }
    if (!_wantPlaying) return;
    switch (s.processingState) {
      case ProcessingState.idle:
      case ProcessingState.completed: // a live stream never "completes": it dropped
        _scheduleDropCheck();
        break;
      case ProcessingState.loading:
      case ProcessingState.buffering:
        // Stuck buffering for a long time = dead connection.
        _stallTimer = Timer(const Duration(seconds: 25), _scheduleDropCheck);
        break;
      case ProcessingState.ready:
        break;
    }
  }

  /// Waits a moment before judging: switching to another feature stops the player first and
  /// only then changes the owner, which must not look like a dropped stream.
  void _scheduleDropCheck({bool fromError = false}) {
    _dropCheck?.cancel();
    _dropCheck = Timer(const Duration(seconds: 2), () {
      if (!_wantPlaying || !_ownsRadio || _connecting || _reconnecting) return;
      final player = _playerService.player;
      final st = player.processingState;
      final dead = st != ProcessingState.ready || (fromError && !player.playing);
      if (dead) _scheduleReconnect();
    });
  }

  void _scheduleReconnect() {
    if (!_wantPlaying) return;
    if (_retry >= _maxRetries) {
      _reconnecting = false;
      notifyListeners();
      return;
    }
    _reconnecting = true;
    final seconds = math.min(30, 3 * (1 << _retry)); // 3, 6, 12, 24, 30, 30
    _retry++;
    _retryTimer?.cancel();
    _retryTimer = Timer(Duration(seconds: seconds), _reconnectNow);
    notifyListeners();
  }

  Future<void> _reconnectNow() async {
    _retryTimer?.cancel();
    final r = _selectedRadio;
    if (!_wantPlaying || r == null || !_canTouchPlayer) return;
    await _play(r, auto: true);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back in the app after the network changed / the phone slept: don't wait for the back-off.
    if (state != AppLifecycleState.resumed) return;
    if (!_wantPlaying || !_ownsRadio || _connecting) return;
    final st = _playerService.player.processingState;
    if (st == ProcessingState.idle || st == ProcessingState.completed || _reconnecting) {
      _retry = 0;
      unawaited(_reconnectNow());
    }
  }

  void _onOwnerChanged() {
    final o = GlobalAudioPlayer.owner.value;
    if (o != AudioOwner.radio) {
      _connecting = false;
      if (o != AudioOwner.adhanPreview) {
        // Another feature (Quran…) took the speaker, or the radio was released.
        _wantPlaying = false;
        _reconnecting = false;
        _retryTimer?.cancel();
        _cancelAdhanResume();
        if (sleepActive) {
          cancelSleepTimer(applyVolume: false);
        }
        if (_fade != 1.0) {
          _fade = 1.0;
          unawaited(_playerService.player.setVolume(1.0));
        }
      }
    }
    notifyListeners();
  }

  // ───────────────────────── sleep timer ─────────────────────────

  void startSleepTimer(Duration d) {
    _sleepTick?.cancel();
    _sleepTotal = d;
    _sleepEnd = DateTime.now().add(d);
    _fade = 1.0;
    unawaited(_prefs.setLastSleepMinutes(d.inMinutes));
    sleepRemaining.value = d;
    _sleepTick = Timer.periodic(const Duration(seconds: 1), (_) => _sleepStep());
    notifyListeners();
  }

  void extendSleepTimer(Duration extra) {
    final end = _sleepEnd;
    if (end == null) {
      startSleepTimer(extra);
      return;
    }
    _sleepEnd = end.add(extra);
    _sleepTotal = (_sleepTotal ?? Duration.zero) + extra;
    _fade = 1.0;
    _applyVolume();
    _sleepStep();
    notifyListeners();
  }

  void cancelSleepTimer({bool applyVolume = true}) {
    _sleepTick?.cancel();
    _sleepTick = null;
    _sleepEnd = null;
    _sleepTotal = null;
    _fade = 1.0;
    sleepRemaining.value = null;
    if (applyVolume) _applyVolume();
    notifyListeners();
  }

  /// Fade window: gentle (up to 5 minutes, at most 40% of the timer) or a short 8 s fade.
  Duration get _fadeWindow {
    const minWin = Duration(seconds: 8);
    if (!_prefs.gradualFade) return minWin;
    final total = _sleepTotal ?? Duration.zero;
    final ms = math.min(const Duration(minutes: 5).inMilliseconds, (total.inMilliseconds * 0.4).round());
    final win = Duration(milliseconds: ms);
    return win < minWin ? minWin : win;
  }

  void _sleepStep() {
    final end = _sleepEnd;
    if (end == null) return;
    final left = end.difference(DateTime.now());
    if (left <= Duration.zero) {
      unawaited(_finishSleep());
      return;
    }
    sleepRemaining.value = left;
    final win = _fadeWindow;
    if (left < win) {
      final f = left.inMilliseconds / win.inMilliseconds; // 1 → 0
      _fade = (f * f).clamp(0.0, 1.0); // quadratic: sounds smoother than a straight line
      _applyVolume();
    }
  }

  Future<void> _finishSleep() async {
    _sleepTick?.cancel();
    _sleepTick = null;
    _sleepEnd = null;
    _sleepTotal = null;
    sleepRemaining.value = null;
    _wantPlaying = false;
    _reconnecting = false;
    _retryTimer?.cancel();
    _cancelAdhanResume();
    _abortPending();
    try {
      await _playerService.pause();
    } catch (e) {
      appLog('sleep pause: $e');
    }
    _fade = 1.0;
    _applyVolume(); // restored while paused: the next play starts at the user's volume
    notifyListeners();
  }

  Future<void> setGradualFade(bool v) async {
    await _prefs.setGradualFade(v);
    notifyListeners();
  }

  // ───────────────────────── Adhan ─────────────────────────

  Future<void> setPauseAtAdhan(bool v) async {
    await _prefs.setPauseAtAdhan(v);
    notifyListeners();
  }

  void _armAdhan() {
    _adhanTimer?.cancel();
    _adhanTimer = null;
    final now = DateTime.now();
    for (final t in AdhanBannerController.adhanTimes.value) {
      final fireAt = t.subtract(_adhanLead);
      if (fireAt.isAfter(now)) {
        _adhanTimer = Timer(fireAt.difference(now), _onAdhanTime);
        return;
      }
    }
  }

  Future<void> _onAdhanTime() async {
    _armAdhan(); // next prayer
    if (!_prefs.pauseAtAdhan) return;
    if (!_ownsRadio || !_playerService.player.playing) return; // only if it is audible now
    _adhanPaused = true;
    _wantPlaying = false; // a deliberate pause is not a dropped stream
    _reconnecting = false;
    _retryTimer?.cancel();
    _abortPending();
    try {
      await _playerService.pause();
    } catch (e) {
      appLog('adhan pause: $e');
    }
    _adhanResumeTimer?.cancel();
    _adhanResumeTimer = Timer(_adhanHold, _resumeAfterAdhan);
    notifyListeners();
  }

  Future<void> _resumeAfterAdhan() async {
    _adhanResumeTimer = null;
    if (!_adhanPaused) return;
    _adhanPaused = false;
    notifyListeners();
    final r = _selectedRadio;
    if (r == null || !_canTouchPlayer) return;
    _wantPlaying = true;
    _retry = 0;
    await _play(r);
  }

  /// The user took control (play / pause / another station): forget the pending auto-resume.
  void _cancelAdhanResume() {
    _adhanResumeTimer?.cancel();
    _adhanResumeTimer = null;
    if (_adhanPaused) {
      _adhanPaused = false;
      notifyListeners();
    }
  }

  // ───────────────────────── lifecycle ─────────────────────────

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _stateSub?.cancel();
    _eventSub?.cancel();
    _retryTimer?.cancel();
    _dropCheck?.cancel();
    _stallTimer?.cancel();
    _sleepTick?.cancel();
    _adhanTimer?.cancel();
    _adhanResumeTimer?.cancel();
    sleepRemaining.dispose();
    GlobalAudioPlayer.owner.removeListener(_onOwnerChanged);
    AdhanBannerController.adhanTimes.removeListener(_armAdhan);
    super.dispose();
  }
}
