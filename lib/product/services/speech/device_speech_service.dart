import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speakdaily/product/services/speech/sound_level_normalizer.dart';
import 'package:speakdaily/product/services/speech/speech_service.dart';
import 'package:speakdaily/product/services/speech/voice_selector.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';
import 'package:speech_to_text/speech_to_text.dart';

final class DeviceSpeechService implements SpeechService {
  new(this._reporter);

  final ErrorReporter _reporter;
  final SpeechToText _recognizer = SpeechToText();
  final FlutterTts _tts = FlutterTts();
  final ValueNotifier<double> _soundLevel = ValueNotifier(0);
  final SoundLevelNormalizer _normalizer = SoundLevelNormalizer();

  Future<bool>? _initialization;
  bool _recognitionReady = false;
  VoidCallback? _onDone;

  @override
  ValueListenable<double> get soundLevel => _soundLevel;

  @override
  bool get isRecognitionAvailable => _recognitionReady;

  @override
  Future<bool> initialize() => _initialization ??= _initialize();

  Future<bool> _initialize() async {
    _recognitionReady = await _recognizer.initialize(
      onStatus: _handleStatus,
      onError: (_) => _finishListening(),
    );
    await _tts.setLanguage(AppConstants.ttsLanguage);
    await _selectBestVoice();
    await _tts.setSpeechRate(
      kIsWeb ? AppConstants.ttsRateWeb : AppConstants.ttsRateMobile,
    );
    await _tts.setPitch(AppConstants.ttsPitch);
    await _tts.awaitSpeakCompletion(true);
    return _recognitionReady;
  }

  @override
  Future<void> listen({
    required SpeechResultCallback onResult,
    required VoidCallback onDone,
  }) async {
    await _tts.stop();
    _onDone = onDone;
    _soundLevel.value = 0;
    await _recognizer.listen(
      onResult: (result) =>
          onResult(result.recognizedWords, isFinal: result.finalResult),
      onSoundLevelChange: (level) =>
          _soundLevel.value = _normalizer.normalize(level),
      listenOptions: SpeechListenOptions(
        localeId: AppConstants.speechLocaleId,
        cancelOnError: true,
        listenMode: ListenMode.dictation,
        pauseFor: AppDurations.speechPause,
        listenFor: AppDurations.speechListenLimit,
      ),
    );
  }

  @override
  Future<void> stopListening() async {
    await _recognizer.stop();
    _soundLevel.value = 0;
  }

  @override
  Future<void> speak(String text) async {
    if (_recognizer.isListening) await _recognizer.stop();
    await _tts.stop();
    await _tts.speak(text);
  }

  @override
  Future<void> stopSpeaking() async {
    await _tts.stop();
  }

  @override
  Future<void> stopAll() async {
    _onDone = null;
    _soundLevel.value = 0;
    await _recognizer.cancel();
    await _tts.stop();
  }

  Future<void> _selectBestVoice() async {
    try {
      for (var i = 0; i < AppConstants.ttsVoiceLoadAttempts; i++) {
        final voices = await _tts.getVoices;
        if (voices is List && voices.isNotEmpty) {
          final voice = VoiceSelector.pick(voices);
          if (voice != null) {
            await _tts.setVoice(voice);
            _reporter.log('TTS voice: ${voice.values.join(' / ')}');
          }
          return;
        }
        await Future<void>.delayed(AppDurations.ttsVoiceLoadRetry);
      }
    } on Object catch (e, st) {
      _reporter.recordError(e, st, reason: 'Speech.selectVoice');
    }
  }

  void _handleStatus(String status) {
    if (status == SpeechToText.doneStatus) _finishListening();
  }

  void _finishListening() {
    final onDone = _onDone;
    _onDone = null;
    _soundLevel.value = 0;
    onDone?.call();
  }
}
