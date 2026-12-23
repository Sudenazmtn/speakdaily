import 'package:flutter/material.dart';
import 'package:speakdaily/features/conversation/cubit/conversation_state.dart';
import 'package:speakdaily/product/init/localization/locale_keys.g.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_orb_specs.dart';
import 'package:speakdaily/product/utils/enums/conversation_phase.dart';

enum ConversationVisual {
  preparing(
    AppColors.violet,
    AppColors.blue,
    LocaleKeys.conversation_phasePreparing,
    AppOrbSpecs.energyPreparing,
  ),
  ready(
    AppColors.violet,
    AppColors.blue,
    LocaleKeys.conversation_phaseReady,
    AppOrbSpecs.energyReady,
  ),
  listening(
    AppColors.cyan,
    AppColors.blue,
    LocaleKeys.conversation_phaseListening,
    AppOrbSpecs.energyListening,
  ),
  thinking(
    AppColors.violet,
    AppColors.pink,
    LocaleKeys.conversation_phaseThinking,
    AppOrbSpecs.energyThinking,
  ),
  speaking(
    AppColors.pink,
    AppColors.violet,
    LocaleKeys.conversation_phaseSpeaking,
    AppOrbSpecs.energySpeaking,
  ),
  finishing(
    AppColors.amber,
    AppColors.pink,
    LocaleKeys.conversation_phaseFinishing,
    AppOrbSpecs.energyFinishing,
  ),
  finished(
    AppColors.green,
    AppColors.cyan,
    LocaleKeys.conversation_phaseFinished,
    AppOrbSpecs.energyFinished,
  );

  new(
    this.primary,
    this.secondary,
    this.labelKey,
    this.baseEnergy,
  );

  final Color primary;
  final Color secondary;
  final String labelKey;
  final double baseEnergy;

  static ConversationVisual of(ConversationState state) {
    if (state.reportStatus.isLoading) return finishing;
    if (state.reportStatus.isSuccess) return finished;
    if (!state.status.isSuccess) return preparing;
    return switch (state.phase) {
      ConversationPhase.idle => ready,
      ConversationPhase.listening => listening,
      ConversationPhase.thinking => thinking,
      ConversationPhase.speaking => speaking,
    };
  }

  bool get showsOrbit =>
      this == preparing || this == thinking || this == finishing;

  IconData get micIcon => switch (this) {
    listening => AppIcons.stop,
    speaking => AppIcons.interrupt,
    _ => AppIcons.mic,
  };

  String get micLabelKey => switch (this) {
    listening => LocaleKeys.conversation_micStop,
    speaking => LocaleKeys.conversation_micInterrupt,
    _ => LocaleKeys.conversation_micStart,
  };

  bool get isBusy => showsOrbit || this == finished;
}
