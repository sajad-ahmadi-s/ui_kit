import 'package:flutter/widgets.dart';
import 'package:ui_kit/src/theme/ui_theme.dart';

/// Normalized audio peaks and a playback position between zero and one.
final class UiWaveform extends StatelessWidget {
  const UiWaveform({
    super.key,
    required this.peaks,
    required this.position,
    required this.label,
    required this.onSeek,
    this.color,
  });
  final List<double> peaks;
  final double position;
  final String label;
  final ValueChanged<double>? onSeek;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final ink = color ?? UiTheme.of(context).colors.primary;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    return Semantics(
      label: label,
      value: '${(100 * position).round()}%',
      increasedValue: onSeek == null
          ? null
          : '${(100 * (position + .05).clamp(0, 1)).round()}%',
      decreasedValue: onSeek == null
          ? null
          : '${(100 * (position - .05).clamp(0, 1)).round()}%',
      onIncrease: onSeek == null
          ? null
          : () => onSeek!((position + .05).clamp(0, 1)),
      onDecrease: onSeek == null
          ? null
          : () => onSeek!((position - .05).clamp(0, 1)),
      child: LayoutBuilder(
        builder: (context, box) {
          void seek(Offset point) {
            final fraction = (point.dx / box.maxWidth).clamp(0.0, 1.0);
            onSeek?.call(rtl ? 1 - fraction : fraction);
          }

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTapUp: onSeek == null
                ? null
                : (event) => seek(event.localPosition),
            onHorizontalDragUpdate: onSeek == null
                ? null
                : (event) => seek(event.localPosition),
            child: SizedBox(
              height: 44,
              width: double.infinity,
              child: CustomPaint(
                painter: _WavePainter(peaks, position, ink, rtl),
              ),
            ),
          );
        },
      ),
    );
  }
}

final class _WavePainter extends CustomPainter {
  const _WavePainter(this.peaks, this.position, this.color, this.rtl);
  final List<double> peaks;
  final double position;
  final Color color;
  final bool rtl;
  @override
  void paint(Canvas canvas, Size size) {
    final count = peaks.isEmpty ? 36 : peaks.length;
    final step = size.width / count;
    final pen = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = (step * .58).clamp(1, 4);
    for (var i = 0; i < count; i++) {
      final x = ((rtl ? count - 1 - i : i) + .5) * step;
      final h = 2 + (peaks.isEmpty ? 0 : peaks[i].clamp(0, 1)) * 14;
      pen.color = i / count < position ? color : color.withValues(alpha: .32);
      canvas.drawLine(
        Offset(x, size.height / 2 - h),
        Offset(x, size.height / 2 + h),
        pen,
      );
    }
  }

  @override
  bool shouldRepaint(_WavePainter old) =>
      old.peaks != peaks ||
      old.position != position ||
      old.color != color ||
      old.rtl != rtl;
}
