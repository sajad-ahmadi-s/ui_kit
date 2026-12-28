import 'package:material_ui/material_ui.dart'
    show InputDecoration, OutlineInputBorder;
import 'package:flutter/widgets.dart';
import 'package:ui_kit/src/theme/ui_theme_data.dart';

InputDecoration uiRoundedInputDecoration(
  UiThemeData theme, {
  required String hintText,
  EdgeInsetsGeometry contentPadding = const EdgeInsetsDirectional.fromSTEB(
    18,
    12,
    4,
    12,
  ),
}) {
  final border = OutlineInputBorder(
    borderRadius: BorderRadius.circular(28),
    borderSide: BorderSide(color: theme.colors.cream2),
  );
  return InputDecoration(
    hintText: hintText,
    filled: true,
    fillColor: theme.colors.cream1,
    contentPadding: contentPadding,
    border: border,
    enabledBorder: border,
    focusedBorder: border.copyWith(
      borderSide: BorderSide(color: theme.colors.primary),
    ),
  );
}
