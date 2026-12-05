import 'dart:async';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../../../../core/services/audio_service.dart';
import '../../../../core/services/radio_player_service.dart';
import '../../../../core/utils/app_logger.dart';
import '../../data/models/radio_model.dart';
import '../../data/repositories/radio_repository.dart';

class RadioProvider extends ChangeNotifier {
  final RadioRepository _repository = RadioRepository();
  final RadioPlayerService _playerService = RadioPlayerService();

  List<RadioModel> _radios = [];
  bool _isLoading = false;
  String? _error;
  String? _playbackError;
  bool _connecting = false;
  RadioModel? _selectedRadio;

  List<RadioModel> get radios => _radios;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get playbackError => _playbackError;
  RadioModel? get selectedRadio => _selectedRadio;

  /// True ONLY when Radio owns the shared audio player and is actively playing.
  bool get isPlaying =>
      GlobalAudioPlayer.isOwnedBy(AudioOwner.radio) &&
      _playerService.player.playing;

  /// True while connecting or buffering a Radio stream.
  bool get isBuffering =>
      _connecting ||
      (GlobalAudioPlayer.isOwnedBy(AudioOwner.radio) &&
          (_playerService.player.processingState == ProcessingState.loading ||
              _playerService.player.processingState ==
                  ProcessingState.buffering));

  Stream<bool> get playingStream => _playerService.player.playingStream
      .map((p) => p && GlobalAudioPlayer.isOwnedBy(AudioOwner.radio));

  double _volume = 1.0;
  double get volume => _volume;

  StreamSubscription<PlayerState>? _stateSub;

  RadioProvider() {
    _stateSub = _playerService.player.playerStateStream.listen((_) {
      notifyListeners();
    });
    GlobalAudioPlayer.owner.addListener(_onOwnerChanged);
  }

  void _onOwnerChanged() {
    if (!GlobalAudioPlayer.isOwnedBy(AudioOwner.radio)) {
      _connecting = false;
    }
    notifyListeners();
  }

  @override
  void dispose() {
    _stateSub?.cancel();
    GlobalAudioPlayer.owner.removeListener(_onOwnerChanged);
    super.dispose();
  }

  Future<void> loadRadios() async {
    if (_radios.isNotEmpty) return;

    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      _radios = await _repository.getRadios();
      if (_radios.isNotEmpty && _selectedRadio == null) {
        _selectedRadio = _radios.first;
      }
    } catch (e) {
      _error = 'load_failed';
      appLog(e);
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> retryLoad() async {
    _radios = [];
    await loadRadios();
  }

  void selectRadio(RadioModel radio) {
    _selectedRadio = radio;
    _playbackError = null;
    notifyListeners();
  }

  Future<void> playSelectedRadio() async {
    if (_selectedRadio != null) {
      await _play(_selectedRadio!);
    }
  }

  Future<void> playSpecificRadio(RadioModel radio) async {
    _selectedRadio = radio;
    await _play(radio);
  }

  Future<void> _play(RadioModel radio) async {
    _connecting = true;
    _playbackError = null;
    notifyListeners();
    try {
      await _playerService.playRadio(radio);
    } on RadioPlaybackException catch (e) {
      _playbackError = e.kind.name;
    } catch (_) {
      _playbackError = RadioPlaybackErrorKind.playbackError.name;
    } finally {
      _connecting = false;
      notifyListeners();
    }
  }

  Future<void> togglePlayPause() async {
    _playbackError = null;
    try {
      if (isPlaying) {
        await _playerService.pause();
      } else if (_selectedRadio != null) {
        await _play(_selectedRadio!);
      }
    } on RadioPlaybackException catch (e) {
      _playbackError = e.kind.name;
    } catch (_) {
      _playbackError = RadioPlaybackErrorKind.playbackError.name;
    }
    notifyListeners();
  }

  Future<void> nextRadio() async {
    if (_radios.isEmpty || _selectedRadio == null) return;
    final currentIndex = _radios.indexOf(_selectedRadio!);
    final nextIndex = (currentIndex + 1) % _radios.length;
    await playSpecificRadio(_radios[nextIndex]);
  }

  Future<void> previousRadio() async {
    if (_radios.isEmpty || _selectedRadio == null) return;
    final currentIndex = _radios.indexOf(_selectedRadio!);
    final prevIndex = (currentIndex - 1 < 0) ? _radios.length - 1 : currentIndex - 1;
    await playSpecificRadio(_radios[prevIndex]);
  }

  void setVolume(double value) {
    _volume = value;
    _playerService.player.setVolume(value);
    notifyListeners();
  }
}
