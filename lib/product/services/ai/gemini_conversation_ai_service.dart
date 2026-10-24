import 'dart:convert';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/model_settings_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/services/ai/conversation_ai_service.dart';
import 'package:speakdaily/product/services/ai/conversation_prompts.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/error/conversation_exception.dart';

final class GeminiConversationAiService implements ConversationAiService {
  new(ModelSettingsModel settings)
    : _partner = FirebaseAI.googleAI().generativeModel(
        model: settings.chatModel,
        systemInstruction: Content.system(ConversationPrompts.partnerRules),
        generationConfig: GenerationConfig(
          temperature: AppConstants.partnerTemperature,
          thinkingConfig: _thinking(settings.chatThinkingLevel),
        ),
      ),
      _coach = FirebaseAI.googleAI().generativeModel(
        model: settings.feedbackModel,
        systemInstruction: Content.system(ConversationPrompts.coachRules),
        generationConfig: GenerationConfig(
          temperature: AppConstants.coachTemperature,
          responseMimeType: 'application/json',
          responseSchema: ConversationPrompts.feedbackSchema,
        ),
      );

  final GenerativeModel _partner;
  final GenerativeModel _coach;
  ChatSession? _chat;

  static ThinkingConfig? _thinking(ThinkingLevel? level) =>
      level == null ? null : ThinkingConfig.withThinkingLevel(level);

  @override
  Future<String> startScenario(ScenarioModel scenario) {
    final chat = _partner.startChat();
    _chat = chat;
    return _send(chat, ConversationPrompts.opening(scenario));
  }

  @override
  Future<String> sendTurn(String userText) {
    final chat = _chat;
    if (chat == null) {
      throw const ConversationException(ConversationError.noActiveScenario);
    }
    final text = userText.trim();
    if (text.isEmpty || text.length > AppConstants.maxUserTextLength) {
      throw const ConversationException(ConversationError.invalidInput);
    }
    return _send(chat, text);
  }

  @override
  Future<SessionFeedbackModel> generateFeedback(
    List<ChatTurnModel> turns,
  ) async {
    final response = await _coach.generateContent([
      Content.text(ConversationPrompts.transcript(turns)),
    ]);
    final raw = response.text;
    if (raw == null || raw.trim().isEmpty) {
      throw const ConversationException(ConversationError.emptyReply);
    }
    return SessionFeedbackModel.fromJson(
      jsonDecode(raw) as Map<String, dynamic>,
    );
  }

  Future<String> _send(ChatSession chat, String text) async {
    final response = await chat.sendMessage(Content.text(text));
    final reply = response.text?.trim();
    if (reply == null || reply.isEmpty) {
      throw const ConversationException(ConversationError.emptyReply);
    }
    return reply;
  }
}
