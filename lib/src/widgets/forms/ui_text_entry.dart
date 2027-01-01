import 'package:material_ui/material_ui.dart' show TextFormField;
import 'package:flutter/services.dart' show TextInputAction;
import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';
import 'package:ui_kit/src/widgets/forms/ui_form_field_frame.dart';

final class UiTextEntry extends StatelessWidget {
  const UiTextEntry({
    super.key,
    this.label,
    this.hint,
    this.error,
    this.placeholder,
    this.initialValue,
    this.controller,
    this.onChanged,
    this.onSubmitted,
    this.enabled = true,
    this.leadingIcon,
    this.prefix,
    this.suffix,
    this.keyboardType,
    this.textInputAction,
    this.focusNode,
    this.obscureText = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.autofillHints,
    this.minLines,
    this.maxLines,
  }) : assert(
         controller == null || initialValue == null,
         'Use either controller or initialValue, not both.',
       ),
       assert(
         leadingIcon == null || prefix == null,
         'Use either leadingIcon or prefix, not both.',
       );

  final String? label;
  final String? hint;
  final String? error;
  final String? placeholder;
  final String? initialValue;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final bool enabled;
  final UiIconKind? leadingIcon;
  final Widget? prefix;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final bool obscureText;
  final bool autocorrect;
  final bool enableSuggestions;
  final Iterable<String>? autofillHints;
  final int? minLines;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final field = _UiTextEntryField(
      label: label,
      initialValue: initialValue,
      controller: controller,
      placeholder: placeholder,
      hasError: error != null,
      enabled: enabled,
      leadingIcon: leadingIcon,
      prefix: prefix,
      suffix: suffix,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      focusNode: focusNode,
      obscureText: obscureText,
      autocorrect: autocorrect,
      enableSuggestions: enableSuggestions,
      autofillHints: autofillHints,
      minLines: minLines,
      maxLines: maxLines,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
    );

    return UiFormFieldFrame(
      label: label,
      hint: hint,
      error: error,
      child: UiFormFocusFrame(enabled: enabled, child: field),
    );
  }
}

final class _UiTextEntryField extends StatelessWidget {
  const _UiTextEntryField({
    required this.hasError,
    this.label,
    required this.enabled,
    this.initialValue,
    this.controller,
    this.placeholder,
    this.leadingIcon,
    this.prefix,
    this.suffix,
    this.keyboardType,
    this.textInputAction,
    this.focusNode,
    this.obscureText = false,
    this.autocorrect = true,
    this.enableSuggestions = true,
    this.autofillHints,
    this.minLines,
    this.maxLines,
    this.onChanged,
    this.onSubmitted,
  });

  final String? label;
  final String? initialValue;
  final TextEditingController? controller;
  final String? placeholder;
  final bool hasError;
  final bool enabled;
  final UiIconKind? leadingIcon;
  final Widget? prefix;
  final Widget? suffix;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final FocusNode? focusNode;
  final bool obscureText;
  final bool autocorrect;
  final bool enableSuggestions;
  final Iterable<String>? autofillHints;
  final int? minLines;
  final int? maxLines;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final leadingContent =
        prefix ??
        (leadingIcon == null
            ? null
            : UiIcon(kind: leadingIcon!, size: 16, color: theme.colors.ink3));
    final startPadding = leadingContent == null ? 16.0 : 40.0;
    const endPadding = 16.0;
    final contentPadding = Directionality.of(context) == TextDirection.rtl
        ? EdgeInsetsDirectional.fromSTEB(startPadding, 11, endPadding, 11)
        : EdgeInsets.fromLTRB(startPadding, 11, endPadding, 11);

    return Stack(
      children: <Widget>[
        Semantics(
          label: label,
          child: TextFormField(
            controller: controller,
            initialValue: controller == null ? initialValue : null,
            enabled: enabled,
            onChanged: enabled ? onChanged : null,
            onFieldSubmitted: enabled ? onSubmitted : null,
            keyboardType: keyboardType,
            textInputAction: textInputAction,
            focusNode: focusNode,
            obscureText: obscureText,
            autocorrect: autocorrect,
            enableSuggestions: enableSuggestions,
            autofillHints: autofillHints,
            minLines: obscureText ? 1 : minLines,
            maxLines: obscureText ? 1 : maxLines,
            cursorColor: theme.colors.ai4,
            style: formInputTextStyle(
              context: context,
              theme: theme,
              enabled: enabled,
            ),
            decoration: formInputDecoration(
              theme: theme,
              contentPadding: contentPadding,
              placeholder: placeholder,
              hasError: hasError,
            ).copyWith(suffixIcon: suffix),
          ),
        ),
        if (leadingContent != null)
          PositionedDirectional(
            start: 14,
            top: 0,
            bottom: 0,
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: leadingContent,
            ),
          ),
      ],
    );
  }
}
