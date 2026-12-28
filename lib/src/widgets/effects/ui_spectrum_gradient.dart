import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';

final class UiSpectrumGradient extends StatelessWidget {
  const UiSpectrumGradient({
    required this.child,
    super.key,
    this.borderRadius,
  });

  final Widget child;
  final BorderRadiusGeometry? borderRadius;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final decoration = BoxDecoration(
      borderRadius: borderRadius,
      // CSS uses a 100deg gradient; this keeps the same themed stops with a
      // stable left-to-right Flutter approximation.
      gradient: LinearGradient(
        colors: <Color>[theme.colors.ai3, theme.colors.ai4, theme.colors.ai5],
        stops: const <double>[0, 0.46, 0.86],
      ),
    );
    final decorated = DecoratedBox(decoration: decoration, child: child);

    if (borderRadius == null) {
      return decorated;
    }

    return ClipRRect(borderRadius: borderRadius!, child: decorated);
  }
}
