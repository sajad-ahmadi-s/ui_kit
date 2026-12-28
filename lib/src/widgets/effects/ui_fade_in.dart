import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';

final class UiFadeIn extends StatelessWidget {
  const UiFadeIn({required this.child, super.key, this.duration});

  final Widget child;
  final Duration? duration;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: duration ?? theme.motion.medium,
      curve: theme.motion.easeOut,
      child: child,
      builder: (context, opacity, child) {
        return Opacity(opacity: opacity, child: child);
      },
    );
  }
}
