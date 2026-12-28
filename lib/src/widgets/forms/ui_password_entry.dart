import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show IconButton;
import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/forms/ui_text_entry.dart';
import 'package:ui_kit/src/widgets/icons/animated/ui_animated_icons.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';

final class UiPasswordEntry extends StatefulWidget {
  const UiPasswordEntry({
    required this.label,
    required this.showPasswordLabel,
    required this.hidePasswordLabel,
    super.key,
    this.controller,
    this.initialValue,
    this.placeholder,
    this.leadingIcon,
    this.enabled = true,
    this.autofillHints = const [AutofillHints.password],
  }) : assert(controller == null || initialValue == null);

  final String label;
  final String showPasswordLabel;
  final String hidePasswordLabel;
  final TextEditingController? controller;
  final String? initialValue;
  final String? placeholder;
  final UiIconKind? leadingIcon;
  final bool enabled;
  final Iterable<String> autofillHints;

  @override
  State<UiPasswordEntry> createState() => _UiPasswordEntryState();
}

final class _UiPasswordEntryState extends State<UiPasswordEntry> {
  bool _visible = false;

  @override
  Widget build(BuildContext context) {
    final colors = UiTheme.of(context).colors;
    return UiTextEntry(
      label: widget.label,
      controller: widget.controller,
      initialValue: widget.initialValue,
      placeholder: widget.placeholder,
      leadingIcon: widget.leadingIcon,
      enabled: widget.enabled,
      autofillHints: widget.autofillHints,
      keyboardType: TextInputType.visiblePassword,
      obscureText: !_visible,
      autocorrect: false,
      enableSuggestions: false,
      suffix: IconButton(
        tooltip: _visible ? widget.hidePasswordLabel : widget.showPasswordLabel,
        onPressed: widget.enabled
            ? () => setState(() => _visible = !_visible)
            : null,
        iconSize: 18,
        // The glyph shows the action, matching the tooltip.
        icon: UiEyeVisibilityIcon(
          isHidden: _visible,
          size: 18,
          color: widget.enabled ? colors.ink2 : colors.ink4,
        ),
      ),
    );
  }
}
