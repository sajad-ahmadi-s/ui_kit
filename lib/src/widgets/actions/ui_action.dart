import 'package:material_ui/material_ui.dart' show CircularProgressIndicator;
import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/tokens/ui_colors.dart';
import 'package:ui_kit/src/tokens/ui_typography.dart';
import 'package:ui_kit/src/theme/ui_theme_data.dart';
import 'package:ui_kit/src/widgets/effects/ui_pressable.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';
import 'package:ui_kit/src/widgets/actions/ui_action_size.dart';
import 'package:ui_kit/src/widgets/actions/ui_action_variant.dart';

final class UiAction extends StatelessWidget {
  const UiAction({
    required this.label,
    required this.onPressed,
    super.key,
    this.variant = UiActionVariant.primary,
    this.size = UiActionSize.medium,
    this.leadingIcon,
    this.trailingIcon,
    this.iconColor,
    this.foregroundColor,
    this.isLoading = false,
  });

  const UiAction.primary({
    required this.label,
    required this.onPressed,
    super.key,
    this.size = UiActionSize.medium,
    this.leadingIcon,
    this.trailingIcon,
    this.iconColor,
    this.foregroundColor,
    this.isLoading = false,
  }) : variant = UiActionVariant.primary;

  const UiAction.secondary({
    required this.label,
    required this.onPressed,
    super.key,
    this.size = UiActionSize.medium,
    this.leadingIcon,
    this.trailingIcon,
    this.iconColor,
    this.foregroundColor,
    this.isLoading = false,
  }) : variant = UiActionVariant.secondary;

  const UiAction.quiet({
    required this.label,
    required this.onPressed,
    super.key,
    this.size = UiActionSize.medium,
    this.leadingIcon,
    this.trailingIcon,
    this.iconColor,
    this.foregroundColor,
    this.isLoading = false,
  }) : variant = UiActionVariant.quiet;

  const UiAction.gold({
    required this.label,
    required this.onPressed,
    super.key,
    this.size = UiActionSize.medium,
    this.leadingIcon,
    this.trailingIcon,
    this.iconColor,
    this.foregroundColor,
    this.isLoading = false,
  }) : variant = UiActionVariant.gold;

  const UiAction.danger({
    required this.label,
    required this.onPressed,
    super.key,
    this.size = UiActionSize.medium,
    this.leadingIcon,
    this.trailingIcon,
    this.iconColor,
    this.foregroundColor,
    this.isLoading = false,
  }) : variant = UiActionVariant.danger;

  final String label;
  final VoidCallback? onPressed;
  final UiActionVariant variant;
  final UiActionSize size;
  final UiIconKind? leadingIcon;
  final UiIconKind? trailingIcon;
  final Color? iconColor;
  final Color? foregroundColor;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final actionSize = _UiActionSizeStyle.from(size);
    final actionVariant = _UiActionVariantStyle.from(theme, variant);
    final effectiveOnPressed = isLoading ? null : onPressed;
    final isDisabled = onPressed == null;
    final isInteractive = effectiveOnPressed != null;
    final showLeadingIcon = !isLoading && leadingIcon != null;
    final showTrailingIcon = !isLoading && trailingIcon != null;

    return Opacity(
      opacity: isDisabled ? 0.4 : 1,
      child: UiPressable(
        enabled: isInteractive,
        onTap: effectiveOnPressed,
        semanticLabel: label,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: actionVariant.backgroundColor,
            borderRadius: BorderRadius.circular(theme.radius.pill),
            border: Border.all(color: actionVariant.borderColor),
            boxShadow: actionVariant.shadows,
          ),
          child: Padding(
            padding: actionSize.padding,
            child: IconTheme(
              data: IconThemeData(
                color: foregroundColor ?? actionVariant.foregroundColor,
                size: _UiActionIcon.size,
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  if (isLoading)
                    _UiActionSpinner(
                      color: foregroundColor ?? actionVariant.spinnerColor,
                    ),
                  if (isLoading && label.isNotEmpty) const _UiGap(),
                  if (showLeadingIcon)
                    _UiActionIcon(
                      kind: leadingIcon!,
                      color:
                          iconColor ??
                          foregroundColor ??
                          actionVariant.foregroundColor,
                    ),
                  if (showLeadingIcon && label.isNotEmpty) const _UiGap(),
                  Text(
                    label,
                    softWrap: false,
                    style: TextStyle(
                      color: foregroundColor ?? actionVariant.foregroundColor,
                      fontFamily:
                          Directionality.of(context) == TextDirection.rtl
                          ? UiTypography.rtlFontFamily
                          : UiTypography.interTightFontFamily,
                      package: UiTypography.fontPackage,
                      fontSize: actionSize.fontSize,
                      height: 1,
                      leadingDistribution: TextLeadingDistribution.even,
                      letterSpacing: 0,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (showTrailingIcon && label.isNotEmpty) const _UiGap(),
                  if (showTrailingIcon)
                    _UiActionIcon(
                      kind: trailingIcon!,
                      color:
                          iconColor ??
                          foregroundColor ??
                          actionVariant.foregroundColor,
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

final class _UiActionSizeStyle {
  const _UiActionSizeStyle({required this.padding, required this.fontSize});

  factory _UiActionSizeStyle.from(UiActionSize size) {
    return switch (size) {
      UiActionSize.small => const _UiActionSizeStyle(
        padding: EdgeInsets.symmetric(vertical: 8, horizontal: 15),
        fontSize: 13,
      ),
      UiActionSize.medium => const _UiActionSizeStyle(
        padding: EdgeInsets.symmetric(vertical: 11, horizontal: 20),
        fontSize: 14,
      ),
      UiActionSize.large => const _UiActionSizeStyle(
        padding: EdgeInsets.symmetric(vertical: 14, horizontal: 28),
        fontSize: 15,
      ),
    };
  }

  final EdgeInsets padding;
  final double fontSize;
}

final class _UiActionVariantStyle {
  const _UiActionVariantStyle({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.borderColor,
    required this.spinnerColor,
    this.shadows,
  });

  factory _UiActionVariantStyle.from(
    UiThemeData theme,
    UiActionVariant variant,
  ) {
    final colors = theme.colors;

    return switch (variant) {
      UiActionVariant.primary => _UiActionVariantStyle(
        backgroundColor: colors.primaryFill,
        foregroundColor: colors.onPrimary,
        borderColor: colors.primaryFill,
        spinnerColor: colors.onPrimary,
        shadows: theme.elevation.button,
      ),
      UiActionVariant.secondary => _UiActionVariantStyle(
        backgroundColor: colors.cream1,
        foregroundColor: colors.primary,
        borderColor: colors.creamShadow,
        spinnerColor: colors.primary,
      ),
      UiActionVariant.quiet => _UiActionVariantStyle(
        backgroundColor: const Color(0x00000000),
        foregroundColor: colors.primary,
        borderColor: const Color(0x00000000),
        spinnerColor: colors.primary,
      ),
      UiActionVariant.gold => _UiActionVariantStyle(
        backgroundColor: colors.gold,
        foregroundColor: UiColors.onSolid(colors.gold),
        borderColor: colors.gold,
        spinnerColor: UiColors.onSolid(colors.gold),
        shadows: const <BoxShadow>[
          BoxShadow(
            color: Color.fromRGBO(192, 137, 46, 0.6),
            offset: Offset(0, 10),
            blurRadius: 22,
            spreadRadius: -12,
          ),
        ],
      ),
      UiActionVariant.danger => _UiActionVariantStyle(
        backgroundColor: colors.cream1,
        foregroundColor: colors.terracotta,
        borderColor: colors.terracottaTint,
        spinnerColor: colors.primary,
      ),
    };
  }

  final Color backgroundColor;
  final Color foregroundColor;
  final Color borderColor;
  final Color spinnerColor;
  final List<BoxShadow>? shadows;
}

final class _UiActionIcon extends StatelessWidget {
  const _UiActionIcon({required this.kind, required this.color});

  static const double size = 15;
  static const double stroke = 2;

  final UiIconKind kind;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return UiIcon(kind: kind, size: size, stroke: stroke, color: color);
  }
}

final class _UiActionSpinner extends StatelessWidget {
  const _UiActionSpinner({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 14,
      child: CircularProgressIndicator(strokeWidth: 2, color: color),
    );
  }
}

final class _UiGap extends StatelessWidget {
  const _UiGap();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(width: 8);
  }
}
