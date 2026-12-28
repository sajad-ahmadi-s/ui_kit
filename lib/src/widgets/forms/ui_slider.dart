import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';

final class UiSlider extends StatelessWidget {
  const UiSlider({
    required this.value,
    super.key,
    this.onChanged,
    this.min = 0,
    this.max = 1,
    this.suffix = '%',
    this.enabled = true,
  }) : assert(max > min, 'max must be greater than min.');

  final double value;
  final ValueChanged<double>? onChanged;
  final double min;
  final double max;
  final String suffix;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    const trackHeight = 6.0;
    const thumbSize = 18.0;

    final theme = UiTheme.of(context);
    final clampedValue = value.clamp(min, max).toDouble();
    final normalizedValue = ((clampedValue - min) / (max - min))
        .clamp(0.0, 1.0)
        .toDouble();
    final isInteractive = enabled && onChanged != null;

    return Opacity(
      opacity: enabled ? 1 : 0.4,
      child: Row(
        children: <Widget>[
          Expanded(
            child: SliderTheme(
              data: SliderTheme.of(context).copyWith(
                trackHeight: trackHeight,
                activeTrackColor: theme.colors.ai4,
                inactiveTrackColor: theme.colors.cream2,
                disabledActiveTrackColor: theme.colors.ai4,
                disabledInactiveTrackColor: theme.colors.cream2,
                overlayShape: SliderComponentShape.noOverlay,
                showValueIndicator: ShowValueIndicator.never,
                tickMarkShape: SliderTickMarkShape.noTickMark,
                thumbShape: _UiSliderThumbShape(
                  borderColor: theme.colors.ai3,
                  size: thumbSize,
                ),
                trackShape: _UiSliderTrackShape(
                  activeGradientColors: <Color>[
                    theme.colors.ai3,
                    theme.colors.ai4,
                    theme.colors.ai5,
                  ],
                  inactiveColor: theme.colors.cream2,
                ),
              ),
              child: Slider(
                value: clampedValue,
                min: min,
                max: max,
                onChanged: isInteractive ? onChanged : null,
              ),
            ),
          ),
          SizedBox(width: theme.spacing.sp3),
          Text(
            '${(normalizedValue * 100).round()}$suffix',
            style: TextStyle(color: theme.colors.ink1, fontSize: 12),
          ),
        ],
      ),
    );
  }
}

final class _UiSliderTrackShape extends SliderTrackShape {
  const _UiSliderTrackShape({
    required this.activeGradientColors,
    required this.inactiveColor,
  });

  final List<Color> activeGradientColors;
  final Color inactiveColor;

  @override
  Rect getPreferredRect({
    required RenderBox parentBox,
    Offset offset = Offset.zero,
    required SliderThemeData sliderTheme,
    bool isEnabled = false,
    bool isDiscrete = false,
  }) {
    final trackHeight = sliderTheme.trackHeight ?? 6;
    final thumbWidth =
        sliderTheme.thumbShape?.getPreferredSize(isEnabled, isDiscrete).width ??
        0;
    final overlayWidth =
        sliderTheme.overlayShape
            ?.getPreferredSize(isEnabled, isDiscrete)
            .width ??
        0;
    final horizontalInset = math.max(thumbWidth, overlayWidth) / 2;
    final trackTop = offset.dy + ((parentBox.size.height - trackHeight) / 2);

    return Rect.fromLTWH(
      offset.dx + horizontalInset,
      trackTop,
      math.max(0, parentBox.size.width - (horizontalInset * 2)),
      trackHeight,
    );
  }

  @override
  void paint(
    PaintingContext context,
    Offset offset, {
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required Animation<double> enableAnimation,
    required Offset thumbCenter,
    Offset? secondaryOffset,
    bool isEnabled = false,
    bool isDiscrete = false,
    required TextDirection textDirection,
  }) {
    final trackRect = getPreferredRect(
      parentBox: parentBox,
      offset: offset,
      sliderTheme: sliderTheme,
      isEnabled: isEnabled,
      isDiscrete: isDiscrete,
    );
    if (trackRect.isEmpty) {
      return;
    }

    final radius = Radius.circular(trackRect.height / 2);
    final inactivePaint = Paint()..color = inactiveColor;
    context.canvas.drawRRect(
      RRect.fromRectAndRadius(trackRect, radius),
      inactivePaint,
    );

    final activeRect = switch (textDirection) {
      TextDirection.ltr => Rect.fromLTRB(
        trackRect.left,
        trackRect.top,
        thumbCenter.dx.clamp(trackRect.left, trackRect.right).toDouble(),
        trackRect.bottom,
      ),
      TextDirection.rtl => Rect.fromLTRB(
        thumbCenter.dx.clamp(trackRect.left, trackRect.right).toDouble(),
        trackRect.top,
        trackRect.right,
        trackRect.bottom,
      ),
    };
    if (activeRect.isEmpty) {
      return;
    }

    final activePaint = Paint()
      ..shader = LinearGradient(
        colors: activeGradientColors,
      ).createShader(activeRect);
    context.canvas.drawRRect(
      RRect.fromRectAndRadius(activeRect, radius),
      activePaint,
    );
  }

  @override
  bool get isRounded => true;
}

final class _UiSliderThumbShape extends SliderComponentShape {
  const _UiSliderThumbShape({
    required this.borderColor,
    required this.size,
  });

  final Color borderColor;
  final double size;

  @override
  Size getPreferredSize(bool isEnabled, bool isDiscrete) {
    return Size.square(size);
  }

  @override
  void paint(
    PaintingContext context,
    Offset center, {
    required Animation<double> activationAnimation,
    required Animation<double> enableAnimation,
    required bool isDiscrete,
    required TextPainter labelPainter,
    required RenderBox parentBox,
    required SliderThemeData sliderTheme,
    required TextDirection textDirection,
    required double value,
    required double textScaleFactor,
    required Size sizeWithOverflow,
  }) {
    final radius = size / 2;
    final shadowPaint = Paint()
      ..color = const Color.fromRGBO(0, 0, 0, 0.2)
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 5);
    final fillPaint = Paint()..color = const Color(0xFFFFFFFF);
    final borderPaint = Paint()
      ..color = borderColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    context.canvas
      ..drawCircle(center + const Offset(0, 2), radius, shadowPaint)
      ..drawCircle(center, radius, fillPaint)
      ..drawCircle(center, radius - 1, borderPaint);
  }
}
