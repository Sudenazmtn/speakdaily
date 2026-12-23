import 'package:flutter/material.dart';
import 'package:speakdaily/product/components/brand/brand_mark_painter.dart';
import 'package:speakdaily/product/utils/constants/app_durations.dart';

final class BrandMark extends StatefulWidget {
  const new({required this.size, super.key, this.animated = false});

  final double size;
  final bool animated;

  @override
  State<BrandMark> createState() => _BrandMarkState();
}

final class _BrandMarkState extends State<BrandMark>
    with SingleTickerProviderStateMixin {
  late final AnimationController _wave = AnimationController(
    vsync: this,
    duration: AppDurations.brandWave,
  );

  bool get _moves =>
      widget.animated && !MediaQuery.disableAnimationsOf(context);

  void _syncWave() {
    if (_moves) {
      if (!_wave.isAnimating) _wave.repeat();
    } else {
      _wave.stop();
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _syncWave();
  }

  @override
  void didUpdateWidget(BrandMark oldWidget) {
    super.didUpdateWidget(oldWidget);
    _syncWave();
  }

  @override
  void dispose() {
    _wave.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RepaintBoundary(
      child: CustomPaint(
        size: Size.square(widget.size),
        painter: BrandMarkPainter(wave: _moves ? _wave : null),
      ),
    );
  }
}
