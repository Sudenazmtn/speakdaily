import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/features/conversation/widget/conversation_visual.dart';
import 'package:speakdaily/features/conversation/widget/voice_waveform_painter.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/constants/app_wave_specs.dart';

final class VoiceWaveform extends StatefulWidget {
  const new({
    required this.visual,
    required this.soundLevel,
    super.key,
    this.height = AppSizes.waveformHeight,
  });

  final ConversationVisual visual;
  final ValueListenable<double> soundLevel;
  final double height;

  @override
  State<VoiceWaveform> createState() => _VoiceWaveformState();
}

final class _VoiceWaveformState extends State<VoiceWaveform>
    with SingleTickerProviderStateMixin {
  late final AnimationController _clock = AnimationController(
    vsync: this,
    duration: AppDurations.waveCycle,
  )..repeat();

  double _amplitude = 0;
  Color? _primary;
  Color? _secondary;

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  double get _targetAmplitude => switch (widget.visual) {
    ConversationVisual.listening =>
      AppWaveSpecs.listeningFloor +
          widget.soundLevel.value * AppWaveSpecs.listeningGain,
    ConversationVisual.speaking => AppWaveSpecs.speakingAmplitude,
    ConversationVisual.thinking ||
    ConversationVisual.preparing => AppWaveSpecs.thinkingAmplitude,
    _ => AppWaveSpecs.restingAmplitude,
  };

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge([_clock, widget.soundLevel]),
        builder: (context, _) {
          final visual = widget.visual;
          _amplitude +=
              (_targetAmplitude - _amplitude) * AppWaveSpecs.amplitudeSmoothing;
          _primary = Color.lerp(
            _primary ?? visual.primary,
            visual.primary,
            AppWaveSpecs.colorSmoothing,
          );
          _secondary = Color.lerp(
            _secondary ?? visual.secondary,
            visual.secondary,
            AppWaveSpecs.colorSmoothing,
          );
          return CustomPaint(
            size: Size(double.infinity, widget.height),
            painter: VoiceWaveformPainter(
              t: _clock.value * 2 * math.pi,
              amplitude: _amplitude,
              primary: _primary ?? visual.primary,
              secondary: _secondary ?? visual.secondary,
            ),
          );
        },
      ),
    );
  }
}
