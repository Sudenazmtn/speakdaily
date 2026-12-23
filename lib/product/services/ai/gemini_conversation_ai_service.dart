import 'dart:convert';

import 'package:firebase_ai/firebase_ai.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/model_settings_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/services/ai/conversation_ai_service.dart';
import 'package:speakdaily/product/services/ai/conversation_prompts.dart';
import 'package:speakdaily/product/services/ai/model_fallback.dart';
import 'package:speakdaily/product/utils/constants/app_ai_constants.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/error/conversation_exception.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';

final class GeminiConversationAiService implements ConversationAiService {
  new(this._settings, ErrorReporter reporter)
    : _chatFallback = ModelFallback(reporter),
      _feedbackFallback = ModelFallback(reporter);

  final ModelSettingsModel _settings;
  final ModelFallback _chatFallback;
  final ModelFallback _feedbackFallback;
  final List<Content> _history = [];

  @override
  Future<String> startScenario(ScenarioModel scenario) {
    _history.clear();
    return _send(ConversationPrompts.opening(scenario));
  }

  @override
  Future<String> sendTurn(String userText) async {
    if (_history.isEmpty) {
      throw const ConversationException(ConversationError.noActiveScenario);
    }
    final text = userText.trim();
    if (text.isEmpty || text.length > AppConstants.maxUserTextLength) {
      throw const ConversationException(ConversationError.invalidInput);
    }
    return await _send(text);
  }

  @override
  Future<SessionFeedbackModel> generateFeedback(List<ChatTurnModel> turns) {
    final prompt = [Content.text(ConversationPrompts.transcript(turns))];
    return _run(
      _settings.feedbackModel,
      fallback: _feedbackFallback,
      timeout: AppDurations.feedbackTimeout,
      request: (model) async => SessionFeedbackModel.fromJson(
        jsonDecode(await _generate(_coach(model), prompt))
            as Map<String, dynamic>,
      ),
    );
  }

  Future<String> _send(String text) async {
    final message = Content.text(text);
    final contents = [..._history, message];
    final reply = await _run(
      _settings.chatModel,
      fallback: _chatFallback,
      timeout: AppDurations.chatReplyTimeout,
      request: (model) => _generate(_partner(model), contents),
    );
    _history
      ..add(message)
      ..add(Content.model([TextPart(reply)]));
    return reply;
  }

  Future<T> _run<T>(
    String model, {
    required ModelFallback fallback,
    required Duration timeout,
    required Future<T> Function(String model) request,
  }) {
    final backup = _settings.backupFor(model);
    return fallback.run(
      primary: () => request(model),
      backup: backup == null ? null : () => request(backup),
      timeout: timeout,
    );
  }

  Future<String> _generate(
    GenerativeModel model,
    List<Content> contents,
  ) async {
    final response = await model.generateContent(contents);
    final text = response.text?.trim();
    if (text == null || text.isEmpty) {
      throw const ConversationException(ConversationError.emptyReply);
    }
    return text;
  }

  GenerativeModel _partner(String model) {
    final thinkingLevel = _settings.chatThinkingLevel;
    return FirebaseAI.googleAI().generativeModel(
      model: model,
      systemInstruction: Content.system(ConversationPrompts.partnerRules),
      generationConfig: GenerationConfig(
        temperature: AppAiConstants.partnerTemperature,
        thinkingConfig: thinkingLevel == null
            ? null
            : ThinkingConfig.withThinkingLevel(thinkingLevel),
      ),
    );
  }

  GenerativeModel _coach(String model) => FirebaseAI.googleAI().generativeModel(
    model: model,
    systemInstruction: Content.system(ConversationPrompts.coachRules),
    generationConfig: GenerationConfig(
      temperature: AppAiConstants.coachTemperature,
      responseMimeType: AppAiConstants.feedbackMimeType,
      responseSchema: ConversationPrompts.feedbackSchema,
    ),
  );
}
