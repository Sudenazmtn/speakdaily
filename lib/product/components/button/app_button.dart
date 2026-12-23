import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/feedback/app_loading_indicator.dart';
import 'package:speakdaily/product/utils/constants/app_colors.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';
import 'package:speakdaily/product/utils/constants/app_gradients.dart';
import 'package:speakdaily/product/utils/constants/app_max_lines.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_radius.dart';
import 'package:speakdaily/product/utils/constants/app_ratios.dart';
import 'package:speakdaily/product/utils/constants/app_shadows.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';
import 'package:speakdaily/product/utils/extensions/context_ext.dart';

enum AppButtonVariant { primary, secondary }

final class AppButton extends StatefulWidget {
  const new({
    required this.label,
    required this.onPressed,
    super.key,
    this.icon,
    this.leading,
    this.isLoading = false,
    this.gradient = AppGradients.primary,
    this.variant = AppButtonVariant.primary,
  });

  final String label;
  final VoidCallback? onPressed;
  final IconData? icon;
  final Widget? leading;
  final bool isLoading;
  final LinearGradient gradient;
  final AppButtonVariant variant;

  @override
  State<AppButton> createState() => _AppButtonState();
}

final class _AppButtonState extends State<AppButton> {
  bool _pressed = false;

  bool get _enabled => widget.onPressed != null && !widget.isLoading;

  void _setPressed(bool value) {
    if (_pressed != value) setState(() => _pressed = value);
  }

  BoxDecoration get _decoration {
    if (widget.variant == AppButtonVariant.secondary) {
      return const BoxDecoration(
        color: AppColors.surfaceHigh,
        borderRadius: AppRadius.allXXL,
        border: Border.fromBorderSide(BorderSide(color: AppColors.stroke)),
      );
    }
    return BoxDecoration(
      gradient: widget.gradient,
      borderRadius: AppRadius.allXXL,
      boxShadow: AppShadows.glow(
        widget.gradient.colors.first,
        strength: _pressed ? AppRatios.glowSoft : AppRatios.buttonGlow,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: _enabled ? (_) => _setPressed(true) : null,
      onTapUp: _enabled ? (_) => _setPressed(false) : null,
      onTapCancel: () => _setPressed(false),
      onTap: _enabled ? widget.onPressed : null,
      child: AnimatedScale(
        scale: _pressed ? AppRatios.buttonPressedScale : 1,
        duration: AppDurations.fast,
        child: AnimatedOpacity(
          opacity: _enabled || widget.isLoading ? 1 : AppRatios.disabledOpacity,
          duration: AppDurations.fast,
          child: Container(
            height: AppSizes.buttonHeight,
            decoration: _decoration,
            child: Center(
              child: widget.isLoading
                  ? const AppLoadingIndicator.inline(color: AppColors.white)
                  : _ButtonLabel(
                      label: widget.label,
                      icon: widget.icon,
                      leading: widget.leading,
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _ButtonLabel extends StatelessWidget {
  const new({required this.label, this.icon, this.leading});

  final String label;
  final IconData? icon;
  final Widget? leading;

  @override
  Widget build(BuildContext context) {
    final icon = this.icon;
    return Padding(
      padding: AppPaddings.horizontalM,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: AppSizes.xs,
        children: [
          ?leading,
          if (icon != null) Icon(icon, color: AppColors.white),
          Flexible(
            child: Text(
              label,
              maxLines: AppMaxLines.single,
              overflow: TextOverflow.ellipsis,
              style: context.textTheme.labelLarge?.copyWith(
                color: AppColors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
