import 'dart:math' as math;

import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/tokens/ui_typography.dart';

final class UiProgressRing extends StatelessWidget {
  const UiProgressRing({
    required this.value,
    super.key,
    this.size = 96,
    this.label,
  });

  final double value;
  final double size;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final clampedValue = value.clamp(0.0, 1.0).toDouble();
    final percent = (clampedValue * 100).round();

    return SizedBox.square(
      dimension: size,
      child: CustomPaint(
        painter: _UiProgressRingPainter(
          value: clampedValue,
          trackColor: theme.colors.cream2,
          colorStart: theme.colors.ai3,
          colorMid: theme.colors.ai4,
          colorEnd: theme.colors.ai5,
        ),
        child: Center(
          child: label == null
              ? RichText(
                  text: TextSpan(
                    children: <InlineSpan>[
                      TextSpan(
                        text: '$percent',
                        style: TextStyle(
                          color: theme.colors.ink0,
                          fontSize: 27,
                          fontFamily: UiTypography.interTightFontFamily,
                          package: UiTypography.fontPackage,
                          fontWeight: FontWeight.w700,
                          letterSpacing:
                              27 * UiTypography.trackingTightEm,
                        ),
                      ),
                      TextSpan(
                        text: '%',
                        style: TextStyle(
                          color: theme.colors.ink3,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                )
              : Text(
                  label!,
                  style: TextStyle(
                    color: theme.colors.ink0,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
        ),
      ),
    );
  }
}

final class _UiProgressRingPainter extends CustomPainter {
  const _UiProgressRingPainter({
    required this.value,
    required this.trackColor,
    required this.colorStart,
    required this.colorMid,
    required this.colorEnd,
  });

  final double value;
  final Color trackColor;
  final Color colorStart;
  final Color colorMid;
  final Color colorEnd;

  @override
  void paint(Canvas canvas, Size size) {
    const strokeWidth = 6.0;
    final radius = (size.width - strokeWidth) / 2;
    final center = Offset(size.width / 2, size.height / 2);
    final rect = Rect.fromCircle(center: center, radius: radius);

    final trackPaint = Paint()
      ..color = trackColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    canvas.drawCircle(center, radius, trackPaint);

    final progressPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round
      ..shader = SweepGradient(
        colors: <Color>[colorStart, colorMid, colorEnd],
        stops: const <double>[0, 0.55, 1],
        transform: const GradientRotation(-math.pi / 2),
      ).createShader(rect);

    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * value,
      false,
      progressPaint,
    );
  }

  @override
  bool shouldRepaint(covariant _UiProgressRingPainter oldDelegate) {
    return value != oldDelegate.value ||
        trackColor != oldDelegate.trackColor ||
        colorStart != oldDelegate.colorStart ||
        colorMid != oldDelegate.colorMid ||
        colorEnd != oldDelegate.colorEnd;
  }
}
