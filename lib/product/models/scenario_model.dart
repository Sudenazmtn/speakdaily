import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/utils/enums/cefr_level.dart';
import 'package:speakdaily/product/utils/enums/scenario_visual.dart';

part 'scenario_model.freezed.dart';

@freezed
abstract class ScenarioModel with _$ScenarioModel {
  const factory({
    required String id,
    required String titleKey,
    required String subtitleKey,
    required String aiBrief,
    required CefrLevel level,
    required int minutes,
    required ScenarioVisual visual,
  }) = _ScenarioModel;
}
