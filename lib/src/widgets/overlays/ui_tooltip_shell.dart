import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';

/// Static tooltip bubble visuals.
///
/// This shell does not manage hover, long-press, accessibility, overlay
/// positioning, or dismissal behavior. Use `UiTooltip` for production
/// tooltip behavior backed by Flutter's native `Tooltip`.
final class UiTooltipShell extends StatelessWidget {
  const UiTooltipShell({
    required this.tooltip,
    required this.child,
    super.key,
    this.visible = true,
  });

  final Widget tooltip;
  final Widget child;
  final bool visible;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        if (visible) _UiTooltipBubble(child: tooltip),
        if (visible) const SizedBox(height: 3),
        child,
      ],
    );
  }
}

final class _UiTooltipBubble extends StatelessWidget {
  const _UiTooltipBubble({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return IgnorePointer(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colors.ink0,
              borderRadius: BorderRadius.circular(theme.radius.sm),
            ),
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
              child: DefaultTextStyle(
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Color(0xFFFFFFFF),
                  fontSize: 11.5,
                  fontWeight: FontWeight.w500,
                ),
                child: child,
              ),
            ),
          ),
          CustomPaint(
            painter: _UiTooltipArrowPainter(color: theme.colors.ink0),
            child: const SizedBox(width: 10, height: 5),
          ),
        ],
      ),
    );
  }
}

final class _UiTooltipArrowPainter extends CustomPainter {
  const _UiTooltipArrowPainter({required this.color});

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final path = Path()
      ..moveTo(0, 0)
      ..lineTo(size.width / 2, size.height)
      ..lineTo(size.width, 0)
      ..close();

    canvas.drawPath(path, Paint()..color = color);
  }

  @override
  bool shouldRepaint(covariant _UiTooltipArrowPainter oldDelegate) {
    return color != oldDelegate.color;
  }
}
