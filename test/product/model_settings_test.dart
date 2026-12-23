import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/product/models/model_settings_model.dart';
import 'package:speakdaily/product/utils/constants/app_ai_constants.dart';
import 'package:speakdaily/product/utils/enums/remote_config_key.dart';

void main() {
  test('cloud voice is used unless the model is set to device', () {
    expect(const ModelSettingsModel().usesCloudVoice, isTrue);
    expect(
      const ModelSettingsModel(voiceModel: ' Device ').usesCloudVoice,
      isFalse,
    );
    expect(
      const ModelSettingsModel(
        voiceModel: AppAiConstants.deviceVoiceModel,
      ).usesCloudVoice,
      isFalse,
    );
  });

  test('chat and report have a different backup model by default', () {
    const settings = ModelSettingsModel();

    expect(settings.backupFor(settings.chatModel), settings.fallbackModel);
    expect(settings.backupFor(settings.feedbackModel), settings.fallbackModel);
  });

  test('another model backs up when the fallback equals the main model', () {
    const settings = ModelSettingsModel(
      chatModel: 'fast',
      feedbackModel: 'accurate',
      fallbackModel: 'fast',
    );

    expect(settings.backupFor('fast'), 'accurate');
    expect(settings.backupFor('accurate'), 'fast');
  });

  test('there is no backup when every model is the same', () {
    const settings = ModelSettingsModel(
      chatModel: 'same',
      feedbackModel: 'same',
      fallbackModel: 'same',
    );

    expect(settings.backupFor('same'), isNull);
  });

  test('remote config template matches RemoteConfigKey defaults', () {
    final template = jsonDecode(
      File('remoteconfig.template.json').readAsStringSync(),
    ) as Map<String, dynamic>;
    final parameters = template['parameters'] as Map<String, dynamic>;
    final templateDefaults = {
      for (final entry in parameters.entries)
        entry.key:
            ((entry.value as Map<String, dynamic>)['defaultValue']
                as Map<String, dynamic>)['value'],
    };

    expect(templateDefaults, RemoteConfigKey.defaults);
  });
}
