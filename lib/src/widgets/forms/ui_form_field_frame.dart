import 'package:material_ui/material_ui.dart'
    show InputDecoration, OutlineInputBorder;
import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/theme/ui_theme_data.dart';

final class UiFormFieldFrame extends StatelessWidget {
  const UiFormFieldFrame({
    required this.child,
    super.key,
    this.label,
    this.hint,
    this.error,
  });

  final String? label;
  final String? hint;
  final String? error;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final supportingText = error ?? hint;

    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          if (label != null)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Text(
                label!.toUpperCase(),
                style: TextStyle(
                  color: theme.colors.ink3,
                  fontFamily: Directionality.of(context) == TextDirection.rtl
                      ? 'Vazirmatn'
                      : null,
                  package: Directionality.of(context) == TextDirection.rtl
                      ? 'ui_kit'
                      : null,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                  letterSpacing: Directionality.of(context) == TextDirection.rtl
                      ? 0
                      : 1.6,
                ),
              ),
            ),
          child,
          if (supportingText != null)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Text(
                supportingText,
                style: TextStyle(
                  color: error == null
                      ? theme.colors.ink3
                      : theme.colors.terracotta,
                  fontFamily: Directionality.of(context) == TextDirection.rtl
                      ? 'Vazirmatn'
                      : null,
                  package: Directionality.of(context) == TextDirection.rtl
                      ? 'ui_kit'
                      : null,
                  fontSize: 11.5,
                ),
              ),
            ),
        ],
      ),
    );
  }
}

final class UiFormFocusFrame extends StatelessWidget {
  const UiFormFocusFrame({
    required this.child,
    required this.enabled,
    super.key,
  });

  final Widget child;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Focus(
      canRequestFocus: false,
      descendantsAreFocusable: enabled,
      child: Builder(
        builder: (context) {
          final hasFocus = Focus.of(context).hasFocus;

          return AnimatedContainer(
            duration: theme.motion.fast,
            curve: theme.motion.easeOut,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(theme.radius.sm),
              boxShadow: hasFocus && enabled
                  ? const <BoxShadow>[
                      BoxShadow(
                        color: Color.fromRGBO(91, 141, 239, 0.15),
                        spreadRadius: 3,
                      ),
                    ]
                  : null,
            ),
            child: child,
          );
        },
      ),
    );
  }
}

InputDecoration formInputDecoration({
  required UiThemeData theme,
  required EdgeInsetsGeometry contentPadding,
  required String? placeholder,
  required bool hasError,
}) {
  final colors = theme.colors;
  final defaultBorder = formInputBorder(
    theme: theme,
    color: hasError ? colors.terracotta : formDefaultBorderColor(theme),
  );
  final focusedBorder = formInputBorder(
    theme: theme,
    color: hasError ? colors.terracotta : colors.ai4,
  );

  return InputDecoration(
    isDense: true,
    filled: true,
    fillColor: colors.cream1,
    hintText: placeholder,
    hintStyle: TextStyle(
      color: colors.ink3,
      fontFamily: 'Vazirmatn',
      package: 'ui_kit',
      fontSize: 14,
    ),
    contentPadding: contentPadding,
    border: defaultBorder,
    enabledBorder: defaultBorder,
    disabledBorder: defaultBorder,
    focusedBorder: focusedBorder,
  );
}

Color formDefaultBorderColor(UiThemeData theme) =>
    theme.colors.cream1.computeLuminance() < 0.1
    ? theme.colors.ink3
    : theme.colors.cream2;

OutlineInputBorder formInputBorder({
  required UiThemeData theme,
  required Color color,
}) {
  return OutlineInputBorder(
    borderRadius: BorderRadius.circular(theme.radius.sm),
    borderSide: BorderSide(color: color),
  );
}

TextStyle formInputTextStyle({
  required BuildContext context,
  required UiThemeData theme,
  required bool enabled,
  double? height,
}) {
  return TextStyle(
    color: enabled ? theme.colors.ink1 : theme.colors.ink3,
    fontFamily: Directionality.of(context) == TextDirection.rtl
        ? 'Vazirmatn'
        : null,
    package: Directionality.of(context) == TextDirection.rtl ? 'ui_kit' : null,
    fontSize: 14,
    height: height,
  );
}
