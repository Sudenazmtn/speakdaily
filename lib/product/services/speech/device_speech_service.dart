import 'package:flutter/foundation.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:speakdaily/product/services/ai/voice_service.dart';
import 'package:speakdaily/product/services/speech/pcm_audio_player.dart';
import 'package:speakdaily/product/services/speech/sound_level_normalizer.dart';
import 'package:speakdaily/product/services/speech/speech_error_mapper.dart';
import 'package:speakdaily/product/services/speech/speech_service.dart';
import 'package:speakdaily/product/services/speech/voice_player.dart';
import 'package:speakdaily/product/services/speech/voice_selector.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/constants/app_speech_constants.dart';
import 'package:speakdaily/product/utils/error/conversation_exception.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';
import 'package:speech_to_text/speech_recognition_error.dart';
import 'package:speech_to_text/speech_to_text.dart';

final class DeviceSpeechService implements SpeechService {
  new(this._reporter, {this._voice, VoicePlayer? player})
    : _player = player ?? PcmAudioPlayer();

  final ErrorReporter _reporter;
  final VoiceService? _voice;
  final VoicePlayer _player;
  final SpeechToText _recognizer = SpeechToText();
  final FlutterTts _tts = FlutterTts();
  final ValueNotifier<double> _soundLevel = ValueNotifier(0);
  final SoundLevelNormalizer _normalizer = SoundLevelNormalizer();

  Future<bool>? _initialization;
  VoidCallback? _onDone;
  ValueChanged<ConversationError>? _onError;
  int _speechId = 0;

  @override
  ValueListenable<double> get soundLevel => _soundLevel;

  @override
  Future<bool> initialize() async {
    var ready = false;
    try {
      return ready = await (_initialization ??= _initialize());
    } finally {
      if (!ready) _initialization = null;
    }
  }

  Future<bool> _initialize() async {
    final ready = await _recognizer.initialize(
      onStatus: _handleStatus,
      onError: _handleError,
    );
    await _tts.setLanguage(AppSpeechConstants.ttsLanguage);
    await _selectBestVoice();
    await _tts.setSpeechRate(
      kIsWeb ? AppSpeechConstants.ttsRateWeb : AppSpeechConstants.ttsRateMobile,
    );
    await _tts.setPitch(AppSpeechConstants.ttsPitch);
    await _tts.awaitSpeakCompletion(true);
    return ready;
  }

  @override
  Future<void> listen({
    required SpeechResultCallback onResult,
    required VoidCallback onDone,
    required ValueChanged<ConversationError> onError,
  }) async {
    await _stopVoices();
    if (!await initialize()) {
      throw ConversationException(
        await _recognizer.hasPermission
            ? ConversationError.speechUnavailable
            : ConversationError.microphoneUnavailable,
      );
    }
    _onDone = onDone;
    _onError = onError;
    _soundLevel.value = 0;
    await _recognizer.listen(
      onResult: (result) =>
          onResult(result.recognizedWords, isFinal: result.finalResult),
      onSoundLevelChange: (level) =>
          _soundLevel.value = _normalizer.normalize(level),
      listenOptions: SpeechListenOptions(
        localeId: AppSpeechConstants.speechLocaleId,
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
    await _stopVoices();
    final speechId = _speechId;
    if (await _speakWithCloudVoice(text) || speechId != _speechId) return;
    await _tts.speak(text);
  }

  @override
  Future<void> stopSpeaking() => _stopVoices();

  @override
  Future<void> stopAll() async {
    _onDone = null;
    _onError = null;
    _soundLevel.value = 0;
    await _recognizer.cancel();
    await _stopVoices();
  }

  Future<bool> _speakWithCloudVoice(String text) async {
    final voice = _voice;
    if (voice == null) return false;
    var started = false;
    try {
      await _player.play(
        voice.synthesize(text).timeout(AppDurations.voiceChunkTimeout),
        onStart: () => started = true,
      );
      return true;
    } on Object catch (e, st) {
      _reporter.recordError(e, st, reason: AppLogTags.speechCloudVoice);
      return started;
    }
  }

  Future<void> _stopVoices() async {
    _speechId++;
    await _player.stop();
    await _tts.stop();
  }

  Future<void> _selectBestVoice() async {
    try {
      for (var i = 0; i < AppSpeechConstants.ttsVoiceLoadAttempts; i++) {
        final voices = await _tts.getVoices;
        if (voices is List && voices.isNotEmpty) {
          final voice = VoiceSelector.pick(voices);
          if (voice != null) {
            await _tts.setVoice(voice);
            _reporter.log(AppLogTags.deviceVoice(voice.values.join(' / ')));
          }
          return;
        }
        await Future<void>.delayed(AppDurations.ttsVoiceLoadRetry);
      }
    } on Object catch (e, st) {
      _reporter.recordError(e, st, reason: AppLogTags.speechSelectVoice);
    }
  }

  void _handleStatus(String status) {
    if (status == SpeechToText.doneStatus) _finishListening();
  }

  void _handleError(SpeechRecognitionError error) {
    final cause = SpeechErrorMapper.fromCode(error.errorMsg);
    final onError = _onError;
    if (cause != null) _onDone = null;
    _finishListening();
    if (cause != null) onError?.call(cause);
  }

  void _finishListening() {
    final onDone = _onDone;
    _onDone = null;
    _onError = null;
    _soundLevel.value = 0;
    onDone?.call();
  }
}
