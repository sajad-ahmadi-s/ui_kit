import 'package:material_ui/material_ui.dart' show CircularProgressIndicator;
import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';

final class UiLoadingIndicator extends StatelessWidget {
  const UiLoadingIndicator({
    super.key,
    this.size = 18,
    this.strokeWidth = 3,
    this.color,
  });

  final double size;
  final double strokeWidth;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final effectiveColor = color ?? theme.colors.primary;

    return SizedBox.square(
      dimension: size,
      child: CircularProgressIndicator(
        strokeWidth: strokeWidth,
        strokeCap: StrokeCap.round,
        color: effectiveColor,
        backgroundColor: effectiveColor.withValues(alpha: 0.18),
      ),
    );
  }
}
