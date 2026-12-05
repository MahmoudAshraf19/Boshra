import 'dart:async';
import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../../core/services/audio_service.dart';
import '../../../../core/utils/app_logger.dart';
import '../audio/ayah_audio.dart';
import '../models/reciter_model.dart';
import '../quran_meta.dart';
import '../quran_text_source.dart';
import '../stats/reading_stats.dart';

/// The ayah the audio is on right now.
class PlayingAyah {
  final int surah;
  final int ayah;
  const PlayingAyah(this.surah, this.ayah);
  int get global => QuranMeta.globalAyah(surah, ayah);

  @override
  bool operator ==(Object o) => o is PlayingAyah && o.surah == surah && o.ayah == ayah;
  @override
  int get hashCode => Object.hash(surah, ayah);
}

/// Decides when the page may be scrolled automatically: never while the user is touching /
/// has just scrolled the Mushaf by hand.
class ReaderFollowGate {
  ReaderFollowGate._();
  static DateTime _last = DateTime.fromMillisecondsSinceEpoch(0);
  static bool _touching = false;

  static void userScrolled() => _last = DateTime.now();
  static set touching(bool v) {
    _touching = v;
    if (!v) _last = DateTime.now();
  }

  static bool get touching => _touching;
  static void reset() {
    _touching = false;
    _last = DateTime.fromMillisecondsSinceEpoch(0);
  }

  /// Follow-along waits 6 s after the user's last manual scroll.
  static bool get busy => _touching || DateTime.now().difference(_last) < const Duration(seconds: 6);
}

/// ONE place that drives the reader's audio on top of the app-wide player.
///
/// The current ayah is read from the `MediaItem.id` ("surah_ayah") that every playlist in the app
/// already sets, so "follow along" works no matter which screen started the audio
/// (this bar, the surah sheet, the ayah sheet, the home card).
class ReaderPlayback {
  ReaderPlayback._();
  static final ReaderPlayback instance = ReaderPlayback._();
  static const _tag = 'ReaderPlayback';
  static final RegExp _idRe = RegExp(r'^(\d+)_(\d+)$');

  final AudioPlayer _p = GlobalAudioPlayer.player;

  final ValueNotifier<PlayingAyah?> current = ValueNotifier<PlayingAyah?>(null);
  final ValueNotifier<bool> playing = ValueNotifier<bool>(false);
  final ValueNotifier<bool> loading = ValueNotifier<bool>(false);

  /// Page follows the recitation (highlight is always on while audio plays).
  final ValueNotifier<bool> follow = ValueNotifier<bool>(true);
  final ValueNotifier<double> speed = ValueNotifier<double>(1.0);

  /// Each ayah is repeated this many times: 1 = no repeat, 0 = until the user stops it.
  final ValueNotifier<int> repeatEach = ValueNotifier<int>(1);
  final ValueNotifier<bool> loopSurah = ValueNotifier<bool>(false);
  final ValueNotifier<bool> autoNextSurah = ValueNotifier<bool>(false);

  /// Sleep timer: time left, or null when off.
  final ValueNotifier<Duration?> sleepLeft = ValueNotifier<Duration?>(null);
  final ValueNotifier<bool> sleepAtSurahEnd = ValueNotifier<bool>(false);

  bool _attached = false;
  AudioSource? _mine; // the source this class loaded (to recognise "my" playback)
  int? _lastIndex;
  int _loopsDone = 1;
  bool _arabic = true;
  Timer? _sleepTick;
  DateTime? _sleepAt;

  bool get hasAudio => current.value != null;

  Future<void> attach() async {
    if (_attached) return;
    _attached = true;
    try {
      final p = await SharedPreferences.getInstance();
      follow.value = p.getBool('rp_follow') ?? true;
      speed.value = p.getDouble('rp_speed') ?? 1.0;
      repeatEach.value = p.getInt('rp_repeat') ?? 1;
      loopSurah.value = p.getBool('rp_loop') ?? false;
      autoNextSurah.value = p.getBool('rp_next') ?? false;
    } catch (_) {}
    ReadingStats.instance.isListening = () => playing.value;
    _p.sequenceStateStream.listen(_onSequence);
    _p.playerStateStream.listen(_onPlayerState);
    _p.positionDiscontinuityStream.listen(_onDiscontinuity);
  }

  bool get _isMine => _mine != null && identical(_p.audioSource, _mine);

  // ───────────────────────────── start / stop ─────────────────────────────

  String _reciterNameOf(ReciterModel r) => _arabic ? r.nameAr : r.nameEn;

  Future<ReciterModel> _reciter() async {
    final p = await SharedPreferences.getInstance();
    final id = p.getString('selected_reciter_id');
    return availableReciters.firstWhere((r) => r.id == id, orElse: () => availableReciters[0]);
  }

  /// Plays the surah from [ayah] to its end (ayahs already downloaded play from disk).
  Future<void> playFrom(int surah, int ayah, {required bool arabic}) async {
    await attach();
    _arabic = arabic;
    ReaderFollowGate.reset();
    loading.value = true;
    try {
      final r = await _reciter();
      final name = QuranTextSource.meta(surah).name;
      final sources = await AyahAudio.playlist(
        reciterId: r.id,
        surah: surah,
        tagFor: (n) => MediaItem(
          id: '${surah}_$n',
          album: name,
          title: arabic ? 'الآية $n' : 'Ayah $n',
          artist: _reciterNameOf(r),
        ),
      );
      final src = ConcatenatingAudioSource(children: sources);
      _mine = src;
      _lastIndex = null;
      await GlobalAudioPlayer.claim(AudioOwner.quran);
      await _p.stop();
      await _p.setAudioSource(src, initialIndex: (ayah - 1).clamp(0, sources.length - 1), initialPosition: Duration.zero);
      await _applyModes();
      unawaited(_p.play());
    } catch (e, s) {
      AppLogger.e(_tag, e, s, 'playFrom $surah:$ayah');
      rethrow;
    } finally {
      loading.value = false;
    }
  }

  /// Plays ONE ayah only (used by "آية لحالتك").
  Future<void> playSingle(int surah, int ayah, {required bool arabic}) async {
    await attach();
    _arabic = arabic;
    ReaderFollowGate.reset();
    loading.value = true;
    try {
      final r = await _reciter();
      final src = await AyahAudio.source(
        reciterId: r.id,
        surah: surah,
        ayahInSurah: ayah,
        tag: MediaItem(
          id: '${surah}_$ayah',
          album: QuranTextSource.meta(surah).name,
          title: arabic ? 'الآية $ayah' : 'Ayah $ayah',
          artist: _reciterNameOf(r),
        ),
      );
      _mine = src;
      _lastIndex = null;
      await GlobalAudioPlayer.claim(AudioOwner.quran);
      await _p.stop();
      await _p.setAudioSource(src);
      await _applyModes();
      unawaited(_p.play());
    } catch (e, s) {
      AppLogger.e(_tag, e, s, 'playSingle $surah:$ayah');
      rethrow;
    } finally {
      loading.value = false;
    }
  }

  Future<void> toggle() async {
    if (_p.playing) {
      await _p.pause();
    } else {
      unawaited(_p.play());
    }
  }

  Future<void> next() async {
    if (_p.hasNext) await _p.seekToNext();
  }

  Future<void> prev() async {
    if (_p.hasPrevious) await _p.seekToPrevious();
  }

  Future<void> stop() async {
    _mine = null;
    await _p.stop();
    await _p.setVolume(1.0);
    current.value = null;
    playing.value = false;
    setSleep(null);
  }

  // ───────────────────────────── modes ─────────────────────────────

  Future<void> _applyModes() async {
    _loopsDone = 1;
    final r = repeatEach.value;
    final wrap = loopSurah.value && !sleepAtSurahEnd.value;
    try {
      await _p.setLoopMode(r == 1 ? (wrap ? LoopMode.all : LoopMode.off) : LoopMode.one);
      await _p.setSpeed(speed.value);
    } catch (_) {}
  }

  Future<void> _save() async {
    try {
      final p = await SharedPreferences.getInstance();
      await p.setBool('rp_follow', follow.value);
      await p.setDouble('rp_speed', speed.value);
      await p.setInt('rp_repeat', repeatEach.value);
      await p.setBool('rp_loop', loopSurah.value);
      await p.setBool('rp_next', autoNextSurah.value);
    } catch (_) {}
  }

  Future<void> setFollow(bool v) async {
    follow.value = v;
    if (v) ReaderFollowGate.reset();
    await _save();
  }

  Future<void> setSpeed(double v) async {
    speed.value = v;
    try {
      await _p.setSpeed(v);
    } catch (_) {}
    await _save();
  }

  static const List<double> speeds = [0.75, 1.0, 1.25, 1.5, 2.0];

  Future<void> cycleSpeed() async {
    final i = speeds.indexWhere((s) => (s - speed.value).abs() < 0.01);
    await setSpeed(speeds[(i + 1) % speeds.length]);
  }

  Future<void> setRepeatEach(int n) async {
    repeatEach.value = n;
    if (_isMine) await _applyModes();
    await _save();
  }

  Future<void> setLoopSurah(bool v) async {
    loopSurah.value = v;
    if (_isMine) await _applyModes();
    await _save();
  }

  Future<void> setAutoNextSurah(bool v) async {
    autoNextSurah.value = v;
    await _save();
  }

  // ───────────────────────────── sleep timer ─────────────────────────────

  /// [d] = null → off. The audio fades out over 3 s, then pauses.
  void setSleep(Duration? d, {bool atSurahEnd = false}) {
    _sleepTick?.cancel();
    _sleepTick = null;
    _sleepAt = null;
    sleepLeft.value = null;
    final wasEnd = sleepAtSurahEnd.value;
    sleepAtSurahEnd.value = atSurahEnd;
    if (wasEnd != atSurahEnd && _isMine) unawaited(_applyModes());
    if (d == null) return;
    _sleepAt = DateTime.now().add(d);
    sleepLeft.value = d;
    _sleepTick = Timer.periodic(const Duration(seconds: 1), (_) {
      final left = _sleepAt!.difference(DateTime.now());
      if (left.inMilliseconds <= 0) {
        _sleepTick?.cancel();
        _sleepTick = null;
        sleepLeft.value = null;
        unawaited(_fadeOutAndPause());
      } else {
        sleepLeft.value = left;
      }
    });
  }

  Future<void> _fadeOutAndPause() async {
    try {
      for (var i = 9; i >= 0; i--) {
        await _p.setVolume(i / 10);
        await Future<void>.delayed(const Duration(milliseconds: 300));
      }
      await _p.pause();
    } finally {
      await _p.setVolume(1.0);
    }
  }

  // ───────────────────────────── player events ─────────────────────────────

  void _onSequence(SequenceState? s) {
    PlayingAyah? n;
    final tag = s?.currentSource?.tag;
    if (tag is MediaItem) {
      final m = _idRe.firstMatch(tag.id);
      if (m != null) n = PlayingAyah(int.parse(m.group(1)!), int.parse(m.group(2)!));
    }
    final idx = s?.currentIndex;
    if (idx != _lastIndex) {
      _lastIndex = idx;
      _loopsDone = 1;
      // A new ayah starts: re-arm "repeat each ayah" (it was released while the last repeat played).
      if (_isMine && repeatEach.value >= 2) {
        unawaited(_p.setLoopMode(LoopMode.one).catchError((Object _) {}));
      }
    }
    if (n != current.value) {
      current.value = n;
      if (n != null && _p.playing) ReadingStats.instance.noteListened(n.surah);
    }
  }

  void _onDiscontinuity(PositionDiscontinuity d) {
    if (!_isMine || d.reason != PositionDiscontinuityReason.autoAdvance) return;
    final r = repeatEach.value;
    if (r < 2) return; // 1 = no repeat, 0 = until stopped (LoopMode.one stays on)
    if (d.previousEvent.currentIndex == d.event.currentIndex) {
      // the same ayah just started again
      _loopsDone++;
      if (_loopsDone >= r) {
        // this is the LAST repetition: release the loop so the next ayah follows
        unawaited(_p
            .setLoopMode(loopSurah.value && !sleepAtSurahEnd.value ? LoopMode.all : LoopMode.off)
            .catchError((Object _) {}));
      }
    }
  }

  void _onPlayerState(PlayerState st) {
    playing.value = st.playing;
    if (st.processingState == ProcessingState.completed && _isMine) {
      unawaited(_onCompleted());
    }
  }

  Future<void> _onCompleted() async {
    final last = current.value;
    if (autoNextSurah.value && !sleepAtSurahEnd.value && last != null && last.surah < 114) {
      try {
        await playFrom(last.surah + 1, 1, arabic: _arabic);
        return;
      } catch (_) {/* fall through → stop */}
    }
    await stop();
  }
}
