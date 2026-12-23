import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:speakdaily/features/conversation/widget/conversation_visual.dart';
import 'package:speakdaily/features/conversation/widget/mic_ripple_ring.dart';
import 'package:speakdaily/product/components/feedback/app_loading_indicator.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_gradients.dart';
import 'package:speakdaily/product/utils/constants/app_icons.dart';
import 'package:speakdaily/product/utils/constants/app_keys.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';
import 'package:speakdaily/product/utils/constants/app_ripple_specs.dart';
import 'package:speakdaily/product/utils/constants/app_shadows.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class GlowMicButton extends StatefulWidget {
  const new({
    required this.visual,
    required this.soundLevel,
    required this.semanticLabel,
    required this.onPressed,
    super.key,
  });

  final ConversationVisual visual;
  final ValueListenable<double> soundLevel;
  final String semanticLabel;
  final VoidCallback onPressed;

  @override
  State<GlowMicButton> createState() => _GlowMicButtonState();
}

final class _GlowMicButtonState extends State<GlowMicButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ripple = AnimationController(
    vsync: this,
    duration: AppDurations.rippleCycle,
  );
  bool _pressed = false;

  bool get _listening => widget.visual == ConversationVisual.listening;

  @override
  void initState() {
    super.initState();
    _syncRipple();
  }

  @override
  void didUpdateWidget(GlowMicButton oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.visual != widget.visual) _syncRipple();
  }

  void _syncRipple() {
    if (_listening) {
      _ripple.repeat();
    } else {
      _ripple.value = 0;
    }
  }

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  @override
  void dispose() {
    _ripple.dispose();
    super.dispose();
  }

  IconData get _icon => switch (widget.visual) {
    ConversationVisual.listening => AppIcons.stop,
    ConversationVisual.speaking => AppIcons.interrupt,
    _ => AppIcons.mic,
  };

  @override
  Widget build(BuildContext context) {
    final busy = widget.visual.isBusy;
    final glowColor = _listening ? AppColors.cyan : AppColors.violet;
    return Semantics(
      button: true,
      label: widget.semanticLabel,
      child: GestureDetector(
        onTapDown: busy ? null : (_) => _setPressed(true),
        onTapUp: busy ? null : (_) => _setPressed(false),
        onTapCancel: () => _setPressed(false),
        onTap: busy ? null : widget.onPressed,
        child: SizedBox.square(
          dimension: AppSizes.micButton * AppRippleSpecs.areaScale,
          child: AnimatedBuilder(
            animation: Listenable.merge([_ripple, widget.soundLevel]),
            builder: (context, child) => Stack(
              alignment: Alignment.center,
              children: [
                if (_listening)
                  for (var i = 0; i < AppRippleSpecs.ringCount; i++)
                    MicRippleRing(
                      progress:
                          (_ripple.value + i / AppRippleSpecs.ringCount) % 1,
                      size: AppSizes.micButton,
                      color: glowColor,
                    ),
                AnimatedScale(
                  scale:
                      (_pressed ? AppRatios.micPressedScale : 1) *
                      (1 +
                          (_listening ? widget.soundLevel.value : 0) *
                              AppRatios.micLevelGain),
                  duration: AppDurations.fast,
                  child: child,
                ),
              ],
            ),
            child: AnimatedContainer(
              duration: AppDurations.medium,
              width: AppSizes.micButton,
              height: AppSizes.micButton,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: _listening
                    ? AppGradients.listening
                    : AppGradients.primary,
                boxShadow: AppShadows.glow(
                  glowColor,
                  strength: busy ? AppRatios.glowSoft : AppRatios.glowStrong,
                ),
              ),
              child: AnimatedSwitcher(
                duration: AppDurations.fast,
                transitionBuilder: (child, animation) =>
                    ScaleTransition(scale: animation, child: child),
                child: busy
                    ? const AppLoadingIndicator.inline(
                        key: AppKeys.micBusy,
                        color: AppColors.white,
                      )
                    : Icon(
                        _icon,
                        key: ValueKey(_icon),
                        color: AppColors.white,
                        size: AppSizes.xxxl,
                      ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
