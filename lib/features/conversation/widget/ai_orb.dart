import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/features/conversation/widget/ai_orb_painter.dart';
import 'package:speakdaily/features/conversation/widget/conversation_visual.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_orb_specs.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class AiOrb extends StatefulWidget {
  const new({
    required this.visual,
    required this.soundLevel,
    super.key,
    this.size = AppSizes.orbDiameter,
  });

  final ConversationVisual visual;
  final ValueListenable<double> soundLevel;
  final double size;

  @override
  State<AiOrb> createState() => _AiOrbState();
}

final class _AiOrbState extends State<AiOrb>
    with SingleTickerProviderStateMixin {
  late final AnimationController _clock = AnimationController(
    vsync: this,
    duration: AppDurations.orbCycle,
  )..repeat();

  double _energy = 0;
  double _orbit = 0;
  Color? _primary;
  Color? _secondary;

  @override
  void dispose() {
    _clock.dispose();
    super.dispose();
  }

  double _targetEnergy(double t) {
    final visual = widget.visual;
    final pulse = visual == ConversationVisual.speaking
        ? (1 +
                  math.sin(t * AppOrbSpecs.speakingPulseFast) *
                      math.sin(t * AppOrbSpecs.speakingPulseSlow)) /
              2
        : (1 + math.sin(t)) / 2;
    final mic = visual == ConversationVisual.listening
        ? widget.soundLevel.value * AppOrbSpecs.micGain
        : 0;
    return visual.baseEnergy * pulse + mic;
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: AnimatedBuilder(
        animation: Listenable.merge([_clock, widget.soundLevel]),
        builder: (context, _) {
          final visual = widget.visual;
          final t = _clock.value * 2 * math.pi;
          _energy += (_targetEnergy(t) - _energy) * AppOrbSpecs.energySmoothing;
          _orbit +=
              ((visual.showsOrbit ? 1 : 0) - _orbit) *
              AppOrbSpecs.orbitSmoothing;
          _primary = Color.lerp(
            _primary ?? visual.primary,
            visual.primary,
            AppOrbSpecs.colorSmoothing,
          );
          _secondary = Color.lerp(
            _secondary ?? visual.secondary,
            visual.secondary,
            AppOrbSpecs.colorSmoothing,
          );
          return CustomPaint(
            size: Size.square(widget.size * AppOrbSpecs.canvasScale),
            painter: AiOrbPainter(
              t: t,
              energy: _energy,
              orbit: _orbit,
              primary: _primary ?? visual.primary,
              secondary: _secondary ?? visual.secondary,
              radius: widget.size / 2,
            ),
          );
        },
      ),
    );
  }
}
