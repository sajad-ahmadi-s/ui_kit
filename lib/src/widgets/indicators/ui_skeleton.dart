import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';

final class UiSkeletonGroup extends StatefulWidget {
  const UiSkeletonGroup({
    required this.child,
    super.key,
    this.duration = const Duration(milliseconds: 1500),
  });

  final Widget child;
  final Duration duration;

  @override
  State<UiSkeletonGroup> createState() {
    return _UiSkeletonGroupState();
  }
}

final class _UiSkeletonGroupState extends State<UiSkeletonGroup>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: widget.duration)
      ..repeat();
  }

  @override
  void didUpdateWidget(covariant UiSkeletonGroup oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.duration != widget.duration) {
      _controller.duration = widget.duration;
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return _UiSkeletonAnimationScope(
      animation: _controller,
      child: widget.child,
    );
  }
}

final class _UiSkeletonAnimationScope extends InheritedWidget {
  const _UiSkeletonAnimationScope({
    required this.animation,
    required super.child,
  });

  final Animation<double> animation;

  static Animation<double>? maybeOf(BuildContext context) {
    final scope = context
        .dependOnInheritedWidgetOfExactType<_UiSkeletonAnimationScope>();
    return scope?.animation;
  }

  @override
  bool updateShouldNotify(covariant _UiSkeletonAnimationScope oldWidget) {
    return animation != oldWidget.animation;
  }
}

final class UiSkeleton extends StatefulWidget {
  const UiSkeleton({super.key, this.width, this.height = 14, this.radius = 6});

  final double? width;
  final double height;
  final double radius;

  @override
  State<UiSkeleton> createState() {
    return _UiSkeletonState();
  }
}

final class _UiSkeletonState extends State<UiSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final animation = _UiSkeletonAnimationScope.maybeOf(context) ?? _controller;

    return SizedBox(
      width: widget.width,
      height: widget.height,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.radius),
        child: AnimatedBuilder(
          animation: animation,
          builder: (context, _) {
            final slidePercent = Curves.easeInOutCubic.transform(
              animation.value,
            );

            return DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: <Color>[
                    theme.colors.cream2,
                    theme.colors.cream0,
                    theme.colors.cream2,
                  ],
                  stops: const <double>[0.18, 0.5, 0.82],
                  transform: _SlidingGradientTransform(
                    slidePercent: slidePercent,
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

final class _SlidingGradientTransform extends GradientTransform {
  const _SlidingGradientTransform({required this.slidePercent});

  final double slidePercent;

  @override
  Matrix4? transform(Rect bounds, {TextDirection? textDirection}) {
    return Matrix4.translationValues(
      bounds.width * ((slidePercent * 2) - 1),
      0,
      0,
    );
  }
}
