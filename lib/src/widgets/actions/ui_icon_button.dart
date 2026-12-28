import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show Tooltip, TooltipTriggerMode;

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/effects/ui_pressable.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';
import 'package:ui_kit/src/widgets/indicators/ui_loading_indicator.dart';

final class UiIconButton extends StatelessWidget {
  const UiIconButton({
    required this.icon,
    super.key,
    this.onPressed,
    this.onLongPress,
    this.active = false,
    this.isLoading = false,
    this.foregroundColor,
    this.size = 36,
    this.cornerRadius,
    this.tooltip,
  }) : plain = false,
       iconSize = null;

  const UiIconButton.plain({
    required this.icon,
    super.key,
    this.onPressed,
    this.onLongPress,
    this.foregroundColor,
    this.size = 44,
    this.iconSize = 24,
    this.tooltip,
  }) : plain = true,
       active = false,
       isLoading = false,
       cornerRadius = null;

  final bool plain;
  final double? iconSize;

  final UiIconKind icon;
  final VoidCallback? onPressed;
  final VoidCallback? onLongPress;
  final bool active;
  final bool isLoading;
  final Color? foregroundColor;
  final double size;
  final double? cornerRadius;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final isInteractive = onPressed != null && !isLoading;
    final backgroundColor = active
        ? theme.colors.primaryFill
        : theme.colors.cream1;
    final iconColor =
        foregroundColor ??
        (active ? theme.colors.onPrimary : theme.colors.ink1);
    final glyphSize = iconSize ?? size * .44;

    final button = Opacity(
      opacity: isInteractive || isLoading ? 1 : 0.4,
      child: UiPressable(
        enabled: isInteractive,
        onTap: onPressed,
        onLongPress: onLongPress,
        semanticLabel: tooltip,
        child: SizedBox.square(
          dimension: size,
          child: Container(
            decoration: plain
                ? null
                : BoxDecoration(
                    color: backgroundColor,
                    shape: cornerRadius == null
                        ? BoxShape.circle
                        : BoxShape.rectangle,
                    borderRadius: cornerRadius == null
                        ? null
                        : BorderRadius.circular(cornerRadius!),
                    border: Border.all(color: theme.colors.cream2),
                  ),
            child: Center(
              child: isLoading
                  ? UiLoadingIndicator(size: glyphSize, color: iconColor)
                  : UiIcon(
                      kind: icon,
                      size: glyphSize,
                      stroke: plain ? 2 : 1.8,
                      color: iconColor,
                    ),
            ),
          ),
        ),
      ),
    );
    final hint = tooltip;
    return hint == null || Overlay.maybeOf(context) == null
        ? button
        : Tooltip(
            triggerMode: onLongPress == null ? null : TooltipTriggerMode.manual,
            message: hint,
            excludeFromSemantics: true,
            child: button,
          );
  }
}
