import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/theme/ui_theme_data.dart';

enum UiSurfaceVariant { card, row }

final class UiSurface extends StatelessWidget {
  const UiSurface({
    required this.child,
    super.key,
    this.padding,
    this.width,
    this.height,
    this.variant = UiSurfaceVariant.card,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;
  final double? width;
  final double? height;
  final UiSurfaceVariant variant;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final style = _UiSurfaceStyle.from(theme, variant);

    return SizedBox(
      width: width,
      height: height,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colors.cream1,
          border: Border.all(color: theme.colors.cream2),
          borderRadius: BorderRadius.circular(style.radius),
          boxShadow: style.shadows,
        ),
        child: Padding(padding: padding ?? style.padding, child: child),
      ),
    );
  }
}

final class _UiSurfaceStyle {
  const _UiSurfaceStyle({
    required this.padding,
    required this.radius,
    this.shadows,
  });

  factory _UiSurfaceStyle.from(
    UiThemeData theme,
    UiSurfaceVariant variant,
  ) {
    return switch (variant) {
      UiSurfaceVariant.card => _UiSurfaceStyle(
        padding: EdgeInsets.all(theme.spacing.sp6),
        radius: theme.radius.xl,
        shadows: theme.elevation.shadow2,
      ),
      UiSurfaceVariant.row => _UiSurfaceStyle(
        padding: EdgeInsets.symmetric(
          vertical: theme.spacing.sp3,
          horizontal: theme.spacing.sp4,
        ),
        radius: theme.radius.md,
      ),
    };
  }

  final EdgeInsetsGeometry padding;
  final double radius;
  final List<BoxShadow>? shadows;
}
