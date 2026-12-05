import 'package:flutter/foundation.dart';
import 'package:just_audio/just_audio.dart';

import '../utils/app_logger.dart';

/// Identifies which feature currently owns [GlobalAudioPlayer.player].
enum AudioOwner { none, quran, radio, adhanPreview }

/// Snapshot of the shared player before an interrupting preview (e.g. Adhan preview).
class AudioPlaybackSnapshot {
  final AudioOwner previousOwner;
  final bool wasPlaying;
  final Duration position;

  const AudioPlaybackSnapshot({
    required this.previousOwner,
    required this.wasPlaying,
    required this.position,
  });
}

class GlobalAudioPlayer {
  static final AudioPlayer player = AudioPlayer();

  /// Reactive audio ownership notifier so Quran, Radio, and Adhan preview never collide.
  static final ValueNotifier<AudioOwner> owner =
      ValueNotifier<AudioOwner>(AudioOwner.none);

  static bool isOwnedBy(AudioOwner who) => owner.value == who;

  /// Claims ownership of the shared audio session, stopping any conflicting source first.
  static Future<void> claim(
    AudioOwner who, {
    bool stopPrevious = true,
  }) async {
    if (owner.value != who && stopPrevious) {
      try {
        await player.stop();
      } catch (e) {
        appLog('[GlobalAudioPlayer] Error stopping previous owner (${owner.value}): $e');
      }
    }
    owner.value = who;
  }

  /// Suspends the currently playing source (Quran or Radio) for a short preview without
  /// destroying its loaded media source or playback position.
  static Future<AudioPlaybackSnapshot> suspendForPreview({
    AudioOwner previewOwner = AudioOwner.adhanPreview,
  }) async {
    final prevOwner = owner.value;
    bool wasPlaying = false;
    Duration pos = Duration.zero;
    if (prevOwner != AudioOwner.none && prevOwner != previewOwner) {
      try {
        wasPlaying = player.playing;
        pos = player.position;
        if (wasPlaying) {
          await player.pause();
        }
      } catch (e) {
        appLog('[GlobalAudioPlayer] Error suspending previous owner ($prevOwner): $e');
      }
    }
    owner.value = previewOwner;
    return AudioPlaybackSnapshot(
      previousOwner: prevOwner == previewOwner ? AudioOwner.none : prevOwner,
      wasPlaying: wasPlaying,
      position: pos,
    );
  }

  /// Restores the previously suspended playback ONLY if [previewOwner] still owns the session
  /// and the previous source was actively playing before the preview started.
  static Future<void> restoreAfterPreview(
    AudioPlaybackSnapshot? snapshot, {
    AudioOwner previewOwner = AudioOwner.adhanPreview,
  }) async {
    if (owner.value != previewOwner) return;
    final prev = snapshot?.previousOwner ?? AudioOwner.none;
    owner.value = prev;
    if (snapshot != null && snapshot.wasPlaying && prev != AudioOwner.none) {
      try {
        if (snapshot.position > Duration.zero && prev == AudioOwner.quran) {
          await player.seek(snapshot.position);
        }
        await player.play();
      } catch (e) {
        appLog('[GlobalAudioPlayer] Error restoring previous owner ($prev): $e');
      }
    }
  }

  /// Releases ownership if [who] is the current owner.
  static Future<void> release(
    AudioOwner who, {
    bool stopPlayer = false,
  }) async {
    if (owner.value != who) return;
    if (stopPlayer) {
      try {
        await player.stop();
      } catch (_) {}
    }
    owner.value = AudioOwner.none;
  }
}

class AudioService {
  final AudioPlayer _audioPlayer = GlobalAudioPlayer.player;

  AudioPlayer get player => _audioPlayer;

  Future<void> playUrl(String url, {AudioOwner owner = AudioOwner.quran}) async {
    try {
      await GlobalAudioPlayer.claim(owner);
      await _audioPlayer.setUrl(url);
      await _audioPlayer.play();
    } catch (e) {
      appLog("Error playing audio: $e");
    }
  }

  Future<void> pause() async {
    await _audioPlayer.pause();
  }

  Future<void> stop() async {
    await _audioPlayer.stop();
    GlobalAudioPlayer.owner.value = AudioOwner.none;
  }

  Future<void> playPlaylist(List<String> urls, {AudioOwner owner = AudioOwner.quran}) async {
    try {
      await GlobalAudioPlayer.claim(owner);
      final playlist = ConcatenatingAudioSource(
        children: urls.map((url) => AudioSource.uri(Uri.parse(url))).toList(),
      );
      await _audioPlayer.setAudioSource(playlist);
      await _audioPlayer.play();
    } catch (e) {
      appLog("Error playing playlist: $e");
    }
  }

  void dispose() {
    _audioPlayer.stop();
  }
}
