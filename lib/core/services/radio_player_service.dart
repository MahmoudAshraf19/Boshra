import 'dart:async';
import 'dart:io';

import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

import '../../features/radio/data/models/radio_model.dart';
import '../../features/radio/data/radio_image_cache.dart';
import '../utils/app_logger.dart';
import 'audio_service.dart';

enum RadioPlaybackErrorKind {
  noInternet,
  timeout,
  streamUnavailable,
  playbackError,
}

class RadioPlaybackException implements Exception {
  final RadioPlaybackErrorKind kind;
  final String message;

  const RadioPlaybackException(this.kind, this.message);

  @override
  String toString() => 'RadioPlaybackException($kind): $message';
}

class RadioPlayerService {
  static final RadioPlayerService _instance = RadioPlayerService._internal();
  factory RadioPlayerService() => _instance;
  RadioPlayerService._internal();

  static const Duration _openTimeout = Duration(seconds: 15);

  final AudioPlayer _player = GlobalAudioPlayer.player;
  RadioModel? _currentRadio;

  /// Address that worked last time for a station (tried first next time).
  final Map<String, String> _lastGoodUrl = {};

  /// Latest request wins: a slower, older request must never replace a newer one.
  int _reqId = 0;

  AudioPlayer get player => _player;
  RadioModel? get currentRadio => _currentRadio;

  bool get isRadioPlaying =>
      GlobalAudioPlayer.isOwnedBy(AudioOwner.radio) && _player.playing;

  /// Starts playing a radio stream, claiming [AudioOwner.radio] and configuring MediaItem.
  /// Tries the station's addresses in order (last working one first); throws only if all fail.
  /// [force] skips the "already playing this station" shortcut (used when reconnecting).
  Future<void> playRadio(RadioModel radio, {bool force = false}) async {
    if (!force &&
        GlobalAudioPlayer.isOwnedBy(AudioOwner.radio) &&
        _currentRadio?.key == radio.key &&
        _player.playing) {
      return;
    }

    final my = ++_reqId;
    _currentRadio = radio;
    await GlobalAudioPlayer.claim(AudioOwner.radio);

    final urls = _orderedUrls(radio);
    final artUri = await RadioImageCache.instance.artUriFor(radio.img);
    Object? lastError;

    for (final url in urls) {
      if (my != _reqId) return; // superseded by a newer request
      try {
        final audioSource = AudioSource.uri(
          Uri.parse(url),
          tag: MediaItem(
            id: 'radio_${radio.key}',
            album: 'Boshra Live Radio',
            title: radio.name,
            artUri: artUri,
          ),
        );

        await _player.stop();
        await _player.setAudioSource(audioSource).timeout(_openTimeout);
        if (my != _reqId) return;
        _lastGoodUrl[radio.key] = url;
        // NOT awaited: just_audio's play() only completes once playback pauses / stops, so
        // awaiting it kept the UI in the "connecting" state for the whole listening session.
        unawaited(_player.play().catchError((Object e) {
          appLog('📻 [RadioPlayerService] play() error: $e');
        }));
        return;
      } catch (e) {
        // A newer request interrupted this one: not a failure, and must not touch the player.
        if (e is PlayerInterruptedException || my != _reqId) return;
        lastError = e;
        appLog('📻 [RadioPlayerService] ${radio.name} failed on $url: $e');
        await _player.stop().catchError((_) {});
      }
    }
    if (my != _reqId) return;
    throw _map(lastError);
  }

  /// Makes an in-flight [playRadio] give up silently (it will not start playing).
  void cancelPending() => _reqId++;

  List<String> _orderedUrls(RadioModel radio) {
    final all = radio.allUrls;
    final good = _lastGoodUrl[radio.key];
    if (good == null || !all.contains(good)) return all;
    return [good, ...all.where((u) => u != good)];
  }

  RadioPlaybackException _map(Object? e) {
    if (e is TimeoutException) {
      return const RadioPlaybackException(
        RadioPlaybackErrorKind.timeout,
        'Stream connection timed out',
      );
    }
    if (e is SocketException) {
      return const RadioPlaybackException(
        RadioPlaybackErrorKind.noInternet,
        'No internet connection',
      );
    }
    if (e is PlayerException) {
      return RadioPlaybackException(
        RadioPlaybackErrorKind.streamUnavailable,
        e.message ?? 'Stream unavailable',
      );
    }
    return RadioPlaybackException(
      RadioPlaybackErrorKind.playbackError,
      '$e',
    );
  }

  Future<void> pause() async {
    if (GlobalAudioPlayer.isOwnedBy(AudioOwner.radio)) {
      await _player.pause();
    }
  }

  Future<void> stop() async {
    await GlobalAudioPlayer.release(AudioOwner.radio, stopPlayer: true);
  }

  Future<void> togglePlayPause() async {
    if (isRadioPlaying) {
      await _player.pause();
    } else if (_currentRadio != null) {
      // A live stream must be re-opened: resuming would replay stale buffered audio.
      await playRadio(_currentRadio!, force: true);
    }
  }

  void dispose() {
    GlobalAudioPlayer.release(AudioOwner.radio, stopPlayer: true);
  }
}
