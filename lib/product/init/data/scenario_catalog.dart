import 'package:collection/collection.dart';
import 'package:speakdaily/product/init/data/scenario_ids.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/enums/cefr_level.dart';
import 'package:speakdaily/product/utils/enums/scenario_visual.dart';

abstract final class ScenarioCatalog {
  static const List<ScenarioModel> all = [
    ScenarioModel(
      id: ScenarioIds.cafe,
      titleKey: LocaleKeys.scenario_cafeTitle,
      subtitleKey: LocaleKeys.scenario_cafeSubtitle,
      aiBrief: 'Ordering coffee at a cafe. You are the barista.',
      level: CefrLevel.a2,
      minutes: AppConstants.shortSessionMinutes,
      visual: ScenarioVisual.cafe,
    ),
    ScenarioModel(
      id: ScenarioIds.interview,
      titleKey: LocaleKeys.scenario_interviewTitle,
      subtitleKey: LocaleKeys.scenario_interviewSubtitle,
      aiBrief:
          'A job interview for a junior position. You are the interviewer.',
      level: CefrLevel.b2,
      minutes: AppConstants.longSessionMinutes,
      visual: ScenarioVisual.interview,
    ),
    ScenarioModel(
      id: ScenarioIds.smallTalk,
      titleKey: LocaleKeys.scenario_smallTalkTitle,
      subtitleKey: LocaleKeys.scenario_smallTalkSubtitle,
      aiBrief: "Meeting someone new at a friend's party. Make small talk.",
      level: CefrLevel.b1,
      minutes: AppConstants.shortSessionMinutes,
      visual: ScenarioVisual.smallTalk,
    ),
    ScenarioModel(
      id: ScenarioIds.travel,
      titleKey: LocaleKeys.scenario_travelTitle,
      subtitleKey: LocaleKeys.scenario_travelSubtitle,
      aiBrief: 'Checking in at an airport counter. You are the airline agent.',
      level: CefrLevel.b1,
      minutes: AppConstants.shortSessionMinutes,
      visual: ScenarioVisual.travel,
    ),
  ];

  static ScenarioModel? byId(String id) =>
      all.firstWhereOrNull((scenario) => scenario.id == id);
}
