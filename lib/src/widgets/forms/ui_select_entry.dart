import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/tokens/ui_typography.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';
import 'package:ui_kit/src/widgets/forms/ui_form_field_frame.dart';

final class UiSelectEntry extends StatelessWidget {
  const UiSelectEntry({
    required this.value,
    super.key,
    this.label,
    this.hint,
    this.error,
    this.onPressed,
    this.enabled = true,
  });

  final String? label;
  final String value;
  final String? hint;
  final String? error;
  final VoidCallback? onPressed;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final isInteractive = enabled && onPressed != null;

    return UiFormFieldFrame(
      label: label,
      hint: hint,
      error: error,
      child: Semantics(
        button: true,
        enabled: isInteractive,
        child: FocusableActionDetector(
          enabled: isInteractive,
          mouseCursor: isInteractive
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: isInteractive ? onPressed : null,
            child: _UiSelectEntryTrigger(value: value, hasError: error != null),
          ),
        ),
      ),
    );
  }
}

final class _UiSelectEntryTrigger extends StatelessWidget {
  const _UiSelectEntryTrigger({required this.value, required this.hasError});

  final String value;
  final bool hasError;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final border = formInputBorder(
      theme: theme,
      color: hasError ? theme.colors.terracotta : formDefaultBorderColor(theme),
    );

    return SizedBox(
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colors.cream1,
          borderRadius: BorderRadius.circular(theme.radius.sm),
          border: Border.fromBorderSide(border.borderSide),
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(16, 11, 14, 11),
          child: Row(
            children: <Widget>[
              Expanded(
                child: Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: theme.colors.ink1,
                    fontFamily: isRtl
                        ? UiTypography.rtlFontFamily
                        : UiTypography.interTightFontFamily,
                    package: UiTypography.fontPackage,
                    fontSize: 14,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              UiIcon(kind: UiIconKind.down, size: 16, color: theme.colors.ink3),
            ],
          ),
        ),
      ),
    );
  }
}
