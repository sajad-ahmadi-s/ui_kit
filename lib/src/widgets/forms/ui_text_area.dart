import 'package:material_ui/material_ui.dart' show TextFormField;
import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/forms/ui_form_field_frame.dart';

final class UiTextArea extends StatelessWidget {
  const UiTextArea({
    super.key,
    this.label,
    this.hint,
    this.error,
    this.placeholder,
    this.initialValue,
    this.controller,
    this.onChanged,
    this.enabled = true,
    this.minLines = 3,
    this.maxLines,
  }) : assert(
         controller == null || initialValue == null,
         'Use either controller or initialValue, not both.',
       ),
       assert(minLines > 0, 'minLines must be greater than zero.'),
       assert(
         maxLines == null || maxLines >= minLines,
         'maxLines must be greater than or equal to minLines.',
       );

  final String? label;
  final String? hint;
  final String? error;
  final String? placeholder;
  final String? initialValue;
  final TextEditingController? controller;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final int minLines;
  final int? maxLines;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return UiFormFieldFrame(
      label: label,
      hint: hint,
      error: error,
      child: UiFormFocusFrame(
        enabled: enabled,
        child: TextFormField(
          controller: controller,
          initialValue: controller == null ? initialValue : null,
          enabled: enabled,
          onChanged: enabled ? onChanged : null,
          keyboardType: TextInputType.multiline,
          minLines: minLines,
          maxLines: maxLines,
          cursorColor: theme.colors.ai4,
          style: formInputTextStyle(
            context: context,
            theme: theme,
            enabled: enabled,
            height: 1.5,
          ),
          decoration: formInputDecoration(
            theme: theme,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 12,
              horizontal: 16,
            ),
            placeholder: placeholder,
            hasError: error != null,
          ),
        ),
      ),
    );
  }
}
