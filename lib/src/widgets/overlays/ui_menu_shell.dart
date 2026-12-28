import 'dart:ui' show ImageFilter;

import 'package:flutter/services.dart' show LogicalKeyboardKey;
import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';

final class UiMenuShell extends StatelessWidget {
  const UiMenuShell({
    required this.children,
    super.key,
    this.width = 200,
    this.translucent = false,
    this.radius,
    this.padding = const EdgeInsets.all(6),
  });

  final List<Widget> children;
  final double width;
  final bool translucent;
  final double? radius;
  final EdgeInsetsGeometry padding;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final dark = theme.colors.cream0.computeLuminance() < .179;
    final corners = BorderRadius.circular(radius ?? theme.radius.md);
    final panel = DecoratedBox(
      decoration: BoxDecoration(
        color: translucent
            ? theme.colors.cream1.withValues(alpha: dark ? .68 : .78)
            : theme.colors.cream1,
        borderRadius: corners,
        border: Border.all(
          color: translucent
              ? theme.colors.ink0.withValues(alpha: dark ? .20 : .12)
              : theme.colors.cream2,
          width: translucent ? .5 : 1,
        ),
      ),
      child: Padding(
        padding: padding,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: children,
        ),
      ),
    );
    return SizedBox(
      width: width,
      child: DecoratedBox(
        decoration: BoxDecoration(
          borderRadius: corners,
          boxShadow: theme.elevation.shadow3,
        ),
        child: translucent
            ? ClipRRect(
                borderRadius: corners,
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                  child: panel,
                ),
              )
            : panel,
      ),
    );
  }
}

final class UiMenuItem extends StatelessWidget {
  const UiMenuItem({
    required this.label,
    super.key,
    this.onPressed,
    this.leadingIcon,
    this.trailingIcon,
    this.isDanger = false,
    this.enabled = true,
  });

  final String label;
  final VoidCallback? onPressed;
  final UiIconKind? leadingIcon;
  final UiIconKind? trailingIcon;
  final bool isDanger;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final isInteractive = enabled && onPressed != null;
    final foregroundColor = isDanger
        ? theme.colors.terracotta
        : theme.colors.ink1;

    return Semantics(
      button: true,
      enabled: isInteractive,
      child: Opacity(
        opacity: enabled ? 1 : 0.4,
        child: FocusableActionDetector(
          enabled: isInteractive,
          shortcuts: const {
            SingleActivator(LogicalKeyboardKey.enter): ActivateIntent(),
            SingleActivator(LogicalKeyboardKey.space): ActivateIntent(),
          },
          actions: {
            ActivateIntent: CallbackAction<ActivateIntent>(
              onInvoke: (_) {
                onPressed?.call();
                return null;
              },
            ),
          },
          mouseCursor: isInteractive
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: isInteractive ? onPressed : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 11),
              child: Row(
                children: <Widget>[
                  if (leadingIcon != null)
                    UiIcon(
                      kind: leadingIcon!,
                      size: 20,
                      stroke: 1.8,
                      color: foregroundColor,
                    ),
                  if (leadingIcon != null) const SizedBox(width: 11),
                  Expanded(
                    child: Text(
                      label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: foregroundColor, fontSize: 16),
                    ),
                  ),
                  if (trailingIcon != null) const SizedBox(width: 11),
                  if (trailingIcon != null)
                    UiIcon(
                      kind: trailingIcon!,
                      size: 20,
                      stroke: 1.8,
                      color: theme.colors.ink3,
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class UiMenuDivider extends StatelessWidget {
  const UiMenuDivider({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
      child: DecoratedBox(
        decoration: BoxDecoration(color: theme.colors.cream2),
        child: const SizedBox(height: 1),
      ),
    );
  }
}
