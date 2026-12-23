import 'dart:typed_data';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:speakdaily/product/models/model_settings_model.dart';
import 'package:speakdaily/product/services/ai/conversation_prompts.dart';
import 'package:speakdaily/product/services/ai/voice_service.dart';

final class GeminiVoiceService implements VoiceService {
  new(ModelSettingsModel settings)
    : _model = FirebaseAI.googleAI().generativeModel(
        model: settings.voiceModel,
        generationConfig: GenerationConfig(
          responseModalities: [ResponseModalities.audio],
          speechConfig: SpeechConfig(voiceName: settings.voiceName),
        ),
      );

  final GenerativeModel _model;

  static const _audioMimePrefix = 'audio/';

  @override
  Stream<Uint8List> synthesize(String text) async* {
    final responses = _model.generateContentStream([
      Content.text(ConversationPrompts.speech(text)),
    ]);
    await for (final response in responses) {
      final parts = response.candidates.firstOrNull?.content.parts ?? [];
      for (final part in parts) {
        if (part is InlineDataPart &&
            part.mimeType.startsWith(_audioMimePrefix)) {
          yield part.bytes;
        }
      }
    }
  }
}
