import 'package:speech_to_text/speech_to_text.dart';

/// Thin wrapper over `speech_to_text` for "I remember part of an ayah — let me recite it".
/// Needs the `speech_to_text` dependency + microphone / speech permissions (see the README I sent).
class QuranVoiceSearch {
  final SpeechToText _stt = SpeechToText();
  bool _ready = false;
  String _locale = 'ar_SA';
  String? lastError;

  bool get isListening => _stt.isListening;

  Future<bool> init() async {
    if (_ready) return true;
    try {
      _ready = await _stt.initialize(onError: (e) => lastError = e.errorMsg);
      if (_ready) {
        final locales = await _stt.locales();
        final ar = locales.where((l) => l.localeId.toLowerCase().startsWith('ar')).toList();
        if (ar.isNotEmpty) {
          final pick = ar.firstWhere((l) => l.localeId.replaceAll('-', '_').toLowerCase() == 'ar_eg',
              orElse: () => ar.firstWhere((l) => l.localeId.replaceAll('-', '_').toLowerCase() == 'ar_sa', orElse: () => ar.first));
          _locale = pick.localeId;
        }
      }
    } catch (e) {
      lastError = '$e';
      _ready = false;
    }
    return _ready;
  }

  Future<void> start({
    required void Function(String words, bool isFinal) onResult,
    void Function(double level)? onLevel,
  }) async {
    if (!await init()) return;
    await _stt.listen(
      onResult: (r) => onResult(r.recognizedWords, r.finalResult),
      localeId: _locale,
      listenFor: const Duration(seconds: 25),
      pauseFor: const Duration(seconds: 3),
      onSoundLevelChange: onLevel,
      listenOptions: SpeechListenOptions(partialResults: true, cancelOnError: true),
    );
  }

  Future<void> stop() async {
    try {
      await _stt.stop();
    } catch (_) {}
  }

  Future<void> cancel() async {
    try {
      await _stt.cancel();
    } catch (_) {}
  }
}
