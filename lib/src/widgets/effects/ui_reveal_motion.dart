import 'dart:math' as math;

import 'package:flutter/widgets.dart';

/// Fades in [child] while translating it upward into place.
final class UiRevealMotion extends StatelessWidget {
  const UiRevealMotion({
    required this.child,
    super.key,
    this.duration,
    this.curve,
    this.offsetY = defaultOffsetY,
  });

  static const Duration defaultDuration = Duration(milliseconds: 320);
  static const Curve defaultCurve = Curves.linear;
  static const double defaultOffsetY = 12;

  final Widget child;
  final Duration? duration;
  final Curve? curve;
  final double offsetY;

  @override
  Widget build(BuildContext context) {
    final resolvedOffsetY = offsetY.isFinite ? offsetY : defaultOffsetY;

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: resolvedOffsetY, end: 0),
      duration: duration ?? defaultDuration,
      curve: curve ?? defaultCurve,
      child: child,
      builder: (context, value, child) {
        return Transform.translate(
          offset: Offset(0, value),
          child: Opacity(
            opacity: _opacityForOffset(value, resolvedOffsetY),
            alwaysIncludeSemantics: true,
            child: child,
          ),
        );
      },
    );
  }

  double _opacityForOffset(double value, double startOffset) {
    if (startOffset == 0) {
      return 1;
    }

    final opacity = 1 - (value / startOffset);
    if (!opacity.isFinite) {
      return 1;
    }

    return math.max(0, math.min(1, opacity));
  }
}

/// Cross-fades and subtly slides between visual children.
final class UiRevealSwitcher extends StatelessWidget {
  const UiRevealSwitcher({
    required this.child,
    super.key,
    this.duration,
    this.switchInCurve,
    this.switchOutCurve = Curves.easeInCubic,
  });

  final Widget child;
  final Duration? duration;
  final Curve? switchInCurve;
  final Curve switchOutCurve;

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: duration ?? UiRevealMotion.defaultDuration,
      switchInCurve: switchInCurve ?? UiRevealMotion.defaultCurve,
      switchOutCurve: switchOutCurve,
      layoutBuilder: (currentChild, previousChildren) {
        final children = <Widget>[...previousChildren, ?currentChild];

        return LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.hasBoundedWidth && constraints.hasBoundedHeight) {
              return Stack(fit: StackFit.expand, children: children);
            }

            return Stack(children: children);
          },
        );
      },
      transitionBuilder: (child, animation) {
        final offset = Tween<Offset>(
          begin: const Offset(0, 0.02),
          end: Offset.zero,
        ).animate(animation);

        return FadeTransition(
          opacity: animation,
          child: SlideTransition(position: offset, child: child),
        );
      },
      child: child,
    );
  }
}
