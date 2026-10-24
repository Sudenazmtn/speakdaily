import 'dart:math' as math;

final class AppOrbSpecs {
  const new _();

  static const canvasScale = 1.6;

  static const energySmoothing = 0.18;
  static const orbitSmoothing = 0.08;
  static const colorSmoothing = 0.08;
  static const micGain = 0.9;

  static const energyPreparing = 0.15;
  static const energyReady = 0.06;
  static const energyListening = 0.15;
  static const energyThinking = 0.15;
  static const energySpeaking = 0.55;
  static const energyFinishing = 0.15;
  static const energyFinished = 0.04;

  static const speakingPulseFast = 9.0;
  static const speakingPulseSlow = 4.0;

  static const radiusBase = 0.92;
  static const radiusEnergyGain = 0.22;

  static const haloBase = 1.45;
  static const haloEnergyGain = 0.4;
  static const haloBaseAlpha = 0.35;
  static const haloEnergyAlpha = 0.3;
  static const haloShaderRadius = 1.9;

  static const wobblePoints = 72;
  static const wobblePrimaryBase = 0.025;
  static const wobblePrimaryGain = 0.06;
  static const wobblePrimaryLobes = 3.0;
  static const wobblePrimarySpeed = 2.0;
  static const wobbleSecondaryBase = 0.015;
  static const wobbleSecondaryGain = 0.04;
  static const wobbleSecondaryLobes = 5.0;
  static const wobbleSecondarySpeed = 3.0;

  static const highlightOffsetX = -0.3;
  static const highlightOffsetY = -0.35;
  static const highlightRadius = 0.75;
  static const highlightAlpha = 0.55;

  static const orbitRadius = 1.28;
  static const orbitSpeed = 3.0;
  static const double orbitSweep = math.pi * 0.7;
  static const orbitStroke = 4.0;
  static const orbitDotRadius = 4.0;
  static const orbitVisibleThreshold = 0.01;
}
