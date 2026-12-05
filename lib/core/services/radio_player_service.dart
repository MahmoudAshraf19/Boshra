import 'dart:async';
import 'dart:io';

import 'package:just_audio/just_audio.dart';
import 'package:just_audio_background/just_audio_background.dart';

import '../../features/radio/data/models/radio_model.dart';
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

  final AudioPlayer _player = GlobalAudioPlayer.player;
  RadioModel? _currentRadio;

  AudioPlayer get player => _player;
  RadioModel? get currentRadio => _currentRadio;

  bool get isRadioPlaying =>
      GlobalAudioPlayer.isOwnedBy(AudioOwner.radio) && _player.playing;

  /// Starts playing a radio stream, claiming [AudioOwner.radio] and configuring MediaItem.
  Future<void> playRadio(RadioModel radio) async {
    if (GlobalAudioPlayer.isOwnedBy(AudioOwner.radio) &&
        _currentRadio?.id == radio.id &&
        _player.playing) {
      return;
    }

    _currentRadio = radio;
    await GlobalAudioPlayer.claim(AudioOwner.radio);

    try {
      final audioSource = AudioSource.uri(
        Uri.parse(radio.url),
        tag: MediaItem(
          id: 'radio_${radio.id}',
          album: 'Boshra Live Radio',
          title: radio.name,
          artUri: radio.img.isNotEmpty ? Uri.tryParse(radio.img) : null,
        ),
      );

      await _player.stop();
      await _player
          .setAudioSource(audioSource)
          .timeout(const Duration(seconds: 15));
      await _player.play();
    } on TimeoutException {
      appLog('📻 [RadioPlayerService] Stream timeout: ${radio.name}');
      await _player.stop().catchError((_) {});
      throw const RadioPlaybackException(
        RadioPlaybackErrorKind.timeout,
        'Stream connection timed out',
      );
    } on SocketException catch (e) {
      appLog('📻 [RadioPlayerService] No internet: $e');
      await _player.stop().catchError((_) {});
      throw const RadioPlaybackException(
        RadioPlaybackErrorKind.noInternet,
        'No internet connection',
      );
    } on PlayerException catch (e) {
      appLog('📻 [RadioPlayerService] PlayerException (${e.code}): ${e.message}');
      await _player.stop().catchError((_) {});
      throw RadioPlaybackException(
        RadioPlaybackErrorKind.streamUnavailable,
        e.message ?? 'Stream unavailable',
      );
    } catch (e) {
      appLog('📻 [RadioPlayerService] Error playing audio: $e');
      await _player.stop().catchError((_) {});
      throw RadioPlaybackException(
        RadioPlaybackErrorKind.playbackError,
        e.toString(),
      );
    }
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
      if (GlobalAudioPlayer.isOwnedBy(AudioOwner.radio)) {
        await _player.play();
      } else {
        await playRadio(_currentRadio!);
      }
    }
  }

  void dispose() {
    GlobalAudioPlayer.release(AudioOwner.radio, stopPlayer: true);
  }
}
