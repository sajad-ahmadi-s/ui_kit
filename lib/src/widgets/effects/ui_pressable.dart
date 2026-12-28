import 'package:flutter/services.dart' show LogicalKeyboardKey;
import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';

/// Scale and opacity presets for [UiPressable].
enum UiPressableVariant {
  /// Larger tappable cards, rows, and surfaces.
  surface,

  /// Compact controls such as buttons, icon buttons, chips, and filters.
  control,

  /// Very light feedback for dense or nested interactive elements.
  subtle,
}

/// A generic scale/opacity press feedback wrapper for visual-only interaction.
final class UiPressable extends StatefulWidget {
  const UiPressable({
    required this.child,
    super.key,
    this.onTap,
    this.onLongPress,
    this.enabled = true,
    this.variant = UiPressableVariant.control,
    this.borderRadius,
    this.duration,
    this.curve,
    this.pressedScale,
    this.pressedOpacity,
    this.behavior = HitTestBehavior.opaque,
    this.excludeFromSemantics = false,
    this.semanticLabel,
  }) : assert(pressedScale == null || pressedScale > 0),
       assert(
         pressedOpacity == null || (pressedOpacity >= 0 && pressedOpacity <= 1),
       );

  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final bool enabled;
  final UiPressableVariant variant;
  final BorderRadiusGeometry? borderRadius;
  final Duration? duration;
  final Curve? curve;
  final double? pressedScale;
  final double? pressedOpacity;
  final HitTestBehavior behavior;
  final bool excludeFromSemantics;
  final String? semanticLabel;

  @override
  State<UiPressable> createState() => _UiPressableState();
}

final class _UiPressableState extends State<UiPressable> {
  static const Map<ShortcutActivator, Intent> _shortcuts =
      <ShortcutActivator, Intent>{
        SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
        SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
      };

  bool _pressed = false;

  bool get _isInteractive {
    return widget.enabled &&
        (widget.onTap != null || widget.onLongPress != null);
  }

  @override
  void didUpdateWidget(UiPressable oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!_isInteractive && _pressed) {
      _pressed = false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final isInteractive = _isInteractive;
    final duration = widget.duration ?? theme.motion.fast;
    final curve = widget.curve ?? theme.motion.easeOut;
    final scale = _pressed && isInteractive
        ? widget.pressedScale ?? widget.variant.pressedScale
        : 1.0;
    final opacity = _pressed && isInteractive
        ? widget.pressedOpacity ?? widget.variant.pressedOpacity
        : 1.0;

    Widget result = AnimatedScale(
      scale: scale,
      duration: duration,
      curve: curve,
      child: AnimatedOpacity(
        opacity: opacity,
        duration: duration,
        curve: curve,
        child: widget.child,
      ),
    );

    if (widget.borderRadius != null) {
      result = ClipRRect(borderRadius: widget.borderRadius!, child: result);
    }

    result = FocusableActionDetector(
      enabled: isInteractive,
      mouseCursor: isInteractive
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      shortcuts: isInteractive && widget.onTap != null ? _shortcuts : null,
      actions: isInteractive && widget.onTap != null
          ? <Type, Action<Intent>>{
              ActivateIntent: CallbackAction<Intent>(
                onInvoke: (_) => _handleKeyboardActivate(duration),
              ),
            }
          : null,
      child: Listener(
        behavior: widget.behavior,
        onPointerDown: isInteractive ? (_) => _setPressed(true) : null,
        onPointerUp: isInteractive ? (_) => _setPressed(false) : null,
        onPointerCancel: isInteractive ? (_) => _setPressed(false) : null,
        child: GestureDetector(
          behavior: widget.behavior,
          excludeFromSemantics: true,
          onTap: isInteractive ? widget.onTap : null,
          onLongPress: isInteractive ? widget.onLongPress : null,
          child: result,
        ),
      ),
    );

    if (widget.excludeFromSemantics) {
      return result;
    }

    final isSemanticButton =
        widget.onTap != null || widget.onLongPress != null || !widget.enabled;
    final hasSemantics = isSemanticButton || widget.semanticLabel != null;

    if (!hasSemantics) {
      return result;
    }

    return Semantics(
      button: isSemanticButton,
      enabled: isSemanticButton ? isInteractive : null,
      label: widget.semanticLabel,
      onTap: isInteractive ? widget.onTap : null,
      onLongPress: isInteractive ? widget.onLongPress : null,
      child: result,
    );
  }

  Object? _handleKeyboardActivate(Duration duration) {
    _setPressed(true);
    Future<void>.delayed(duration, () {
      if (!mounted) {
        return;
      }

      _setPressed(false);
    });
    widget.onTap?.call();
    return null;
  }

  void _setPressed(bool pressed) {
    if (!mounted || _pressed == pressed || !_isInteractive) {
      return;
    }

    setState(() {
      _pressed = pressed;
    });
  }
}

extension on UiPressableVariant {
  double get pressedScale {
    return switch (this) {
      UiPressableVariant.control => 0.94,
      UiPressableVariant.surface => 0.985,
      UiPressableVariant.subtle => 0.99,
    };
  }

  double get pressedOpacity {
    return switch (this) {
      UiPressableVariant.control => 0.78,
      UiPressableVariant.surface => 0.86,
      UiPressableVariant.subtle => 0.92,
    };
  }
}
