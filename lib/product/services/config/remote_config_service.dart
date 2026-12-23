import 'dart:async';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/foundation.dart';
import 'package:speakdaily/product/models/model_settings_model.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_log_tags.dart';
import 'package:speakdaily/product/utils/enums/remote_config_key.dart';
import 'package:speakdaily/product/utils/error/error_reporter.dart';

final class RemoteConfigService {
  new(this._reporter) : _config = FirebaseRemoteConfig.instance;

  final FirebaseRemoteConfig _config;
  final ErrorReporter _reporter;
  ModelSettingsModel _modelSettings = ModelSettingsModel.fallback();

  ModelSettingsModel get modelSettings => _modelSettings;

  Future<void> activate() async {
    await _config.setConfigSettings(
      RemoteConfigSettings(
        fetchTimeout: AppDurations.remoteConfigFetchTimeout,
        minimumFetchInterval: kDebugMode
            ? AppDurations.remoteConfigMinFetchDebug
            : AppDurations.remoteConfigMinFetchRelease,
      ),
    );
    await _config.setDefaults(RemoteConfigKey.defaults);
    await _config.activate();
    _modelSettings = _readModelSettings();
    unawaited(_fetchForNextLaunch());
  }

  Future<void> _fetchForNextLaunch() async {
    try {
      await _config.fetch();
    } on Object catch (e, st) {
      _reporter.recordError(e, st, reason: AppLogTags.remoteConfigFetch);
    }
  }

  ModelSettingsModel _readModelSettings() {
    String read(RemoteConfigKey key) {
      final value = _config.getString(key.key).trim();
      return value.isEmpty ? key.defaultValue : value;
    }

    return ModelSettingsModel(
      chatModel: read(RemoteConfigKey.chatModel),
      feedbackModel: read(RemoteConfigKey.feedbackModel),
      fallbackModel: read(RemoteConfigKey.fallbackModel),
      chatThinkingLevel: ModelSettingsModel.parseThinkingLevel(
        read(RemoteConfigKey.chatThinkingLevel),
      ),
      voiceModel: read(RemoteConfigKey.voiceModel),
      voiceName: read(RemoteConfigKey.voiceName),
    );
  }
}
