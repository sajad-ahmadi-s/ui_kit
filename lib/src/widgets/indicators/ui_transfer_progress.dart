import 'dart:math' as math;

import 'package:flutter/widgets.dart';
import 'package:ui_kit/src/widgets/effects/ui_pressable.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';

/// A circular transfer indicator with an explicit cancellation action.
final class UiTransferProgress extends StatelessWidget {
  const UiTransferProgress({
    super.key,
    required this.value,
    required this.label,
    required this.cancelLabel,
    required this.onCancel,
    this.showPercentage = true,
  });
  final double value;
  final String label;
  final String cancelLabel;
  final VoidCallback? onCancel;
  final bool showPercentage;
  @override
  Widget build(BuildContext context) {
    final progress = value.clamp(0.0, 1.0);
    return Semantics(
      label: label,
      value: showPercentage ? '${(progress * 100).round()}%' : null,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          UiPressable(
            semanticLabel: cancelLabel,
            onTap: onCancel,
            child: SizedBox.square(
              dimension: 48,
              child: CustomPaint(
                painter: _ProgressPainter(progress),
                child: const Center(
                  child: UiIcon(
                    kind: UiIconKind.x,
                    color: Color(0xFFFFFFFF),
                    size: 20,
                  ),
                ),
              ),
            ),
          ),
          if (showPercentage) const SizedBox(height: 3),
          if (showPercentage)
            Text(
              '${(progress * 100).round()}%',
              style: const TextStyle(
                color: Color(0xFFFFFFFF),
                fontSize: 11,
                decoration: TextDecoration.none,
              ),
            ),
        ],
      ),
    );
  }
}

final class _ProgressPainter extends CustomPainter {
  const _ProgressPainter(this.value);
  final double value;
  @override
  void paint(Canvas canvas, Size size) {
    final center = size.center(Offset.zero);
    final radius = size.shortestSide / 2 - 3;
    canvas.drawCircle(center, radius, Paint()..color = const Color(0x99000000));
    final rect = Rect.fromCircle(center: center, radius: radius);
    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi,
      false,
      Paint()
        ..color = const Color(0x66FFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );
    canvas.drawArc(
      rect,
      -math.pi / 2,
      2 * math.pi * value,
      false,
      Paint()
        ..color = const Color(0xFFFFFFFF)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(covariant _ProgressPainter oldDelegate) =>
      oldDelegate.value != value;
}
