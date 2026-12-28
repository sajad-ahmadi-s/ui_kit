import 'package:material_ui/material_ui.dart'
    show TextFormField, TextField, InputDecoration, InputBorder;
import 'package:flutter/services.dart' show TextInputAction;
import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/effects/ui_pressable.dart';
import 'package:ui_kit/src/widgets/actions/ui_icon_button.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';
import 'package:ui_kit/src/widgets/forms/ui_form_field_frame.dart';
import 'package:ui_kit/src/widgets/forms/ui_rounded_input_decoration.dart';

enum UiSearchFieldVariant { standard, rounded, compact, centered }

/// Generic visual-only search input.
///
/// Callers own search state, debounce policy, result rendering, and behavior.
final class UiSearchField extends StatefulWidget {
  const UiSearchField({
    super.key,
    this.controller,
    this.focusNode,
    this.placeholder = 'Search',
    this.onChanged,
    this.onSubmitted,
    this.onClear,
    this.enabled = true,
    this.autofocus = false,
    this.variant = UiSearchFieldVariant.standard,
    this.leading,
    this.trailing,
  }) : assert(
         variant != UiSearchFieldVariant.centered ||
             (leading == null && trailing == null),
         'Centered search uses built-in icons.',
       );

  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String placeholder;
  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;
  final VoidCallback? onClear;
  final bool enabled;
  final bool autofocus;
  final UiSearchFieldVariant variant;
  final Widget? leading;
  final Widget? trailing;

  @override
  State<UiSearchField> createState() => _UiSearchFieldState();
}

final class _UiSearchFieldState extends State<UiSearchField> {
  late final TextEditingController _ownedController;
  late bool _hasText;

  TextEditingController get _controller {
    return widget.controller ?? _ownedController;
  }

  @override
  void initState() {
    super.initState();
    _ownedController = TextEditingController();
    _hasText = _controller.text.isNotEmpty;
    _controller.addListener(_handleControllerChanged);
  }

  @override
  void didUpdateWidget(UiSearchField oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.controller == widget.controller) {
      return;
    }

    (oldWidget.controller ?? _ownedController).removeListener(
      _handleControllerChanged,
    );
    _hasText = _controller.text.isNotEmpty;
    _controller.addListener(_handleControllerChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_handleControllerChanged);
    _ownedController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    if (widget.variant == UiSearchFieldVariant.centered) {
      return _CenteredSearchField(
        field: widget,
        controller: _controller,
        empty: !_hasText,
        onClear: _clearSearch,
      );
    }
    final leadingContent =
        widget.leading ??
        UiIcon(kind: UiIconKind.search, size: 16, color: theme.colors.ink3);
    final clearButton = widget.enabled && _hasText
        ? UiIconButton(
            icon: UiIconKind.x,
            size: 24,
            tooltip: 'Clear search',
            onPressed: _clearSearch,
          )
        : null;
    final trailingContent = _UiSearchTrailing(
      clearButton: clearButton,
      trailing: widget.trailing,
    );
    final hasTrailingContent = clearButton != null || widget.trailing != null;
    final trailingInset = clearButton != null && widget.trailing != null
        ? 68.0
        : 40.0;

    final field = Stack(
      children: <Widget>[
        TextFormField(
          controller: _controller,
          enabled: widget.enabled,
          autofocus: widget.autofocus,
          focusNode: widget.focusNode,
          textInputAction: TextInputAction.search,
          onChanged: widget.enabled ? widget.onChanged : null,
          onFieldSubmitted: widget.enabled ? widget.onSubmitted : null,
          cursorColor: theme.colors.ai4,
          style: formInputTextStyle(
            context: context,
            theme: theme,
            enabled: widget.enabled,
          ),
          decoration: widget.variant == UiSearchFieldVariant.compact
              ? InputDecoration(
                  isDense: true,
                  filled: true,
                  fillColor: theme.colors.ink0.withValues(alpha: .06),
                  hintText: widget.placeholder,
                  hintStyle: TextStyle(color: theme.colors.ink2),
                  border: InputBorder.none,
                  contentPadding: EdgeInsetsDirectional.fromSTEB(
                    40,
                    9,
                    hasTrailingContent ? trailingInset : 16,
                    9,
                  ),
                )
              : widget.variant == UiSearchFieldVariant.rounded
              ? uiRoundedInputDecoration(
                  theme,
                  hintText: widget.placeholder,
                  contentPadding: EdgeInsetsDirectional.fromSTEB(
                    40,
                    12,
                    hasTrailingContent ? trailingInset : 18,
                    12,
                  ),
                )
              : formInputDecoration(
                  theme: theme,
                  contentPadding: EdgeInsetsDirectional.fromSTEB(
                    40,
                    11,
                    hasTrailingContent ? trailingInset : 16,
                    11,
                  ),
                  placeholder: widget.placeholder,
                  hasError: false,
                ),
        ),
        PositionedDirectional(
          start: 14,
          top: 0,
          bottom: 0,
          child: Align(
            alignment: AlignmentDirectional.centerStart,
            child: leadingContent,
          ),
        ),
        if (hasTrailingContent)
          PositionedDirectional(
            end: 12,
            top: 0,
            bottom: 0,
            child: Align(
              alignment: AlignmentDirectional.centerEnd,
              child: trailingContent,
            ),
          ),
      ],
    );
    return widget.variant != UiSearchFieldVariant.standard
        ? field
        : UiFormFocusFrame(enabled: widget.enabled, child: field);
  }

  void _handleControllerChanged() {
    final nextHasText = _controller.text.isNotEmpty;
    if (_hasText == nextHasText) {
      return;
    }

    setState(() {
      _hasText = nextHasText;
    });
  }

  void _clearSearch() {
    if (!widget.enabled) {
      return;
    }

    _controller.clear();
    widget.onChanged?.call('');
    widget.onClear?.call();
  }
}

final class _UiSearchTrailing extends StatelessWidget {
  const _UiSearchTrailing({required this.clearButton, required this.trailing});

  final Widget? clearButton;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    if (clearButton == null && trailing == null) {
      return const SizedBox.shrink();
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        ?clearButton,
        if (clearButton != null && trailing != null) const SizedBox(width: 6),
        ?trailing,
      ],
    );
  }
}

final class _CenteredSearchField extends StatelessWidget {
  const _CenteredSearchField({
    required this.field,
    required this.controller,
    required this.empty,
    required this.onClear,
  });
  final UiSearchField field;
  final TextEditingController controller;
  final bool empty;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final colors = UiTheme.of(context).colors;
    return SizedBox(
      height: 40,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: colors.cream2,
          borderRadius: BorderRadius.circular(32),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            TextField(
              controller: controller,
              textInputAction: TextInputAction.search,
              textAlignVertical: TextAlignVertical.center,
              enabled: field.enabled,
              focusNode: field.focusNode,
              autofocus: field.autofocus,
              onSubmitted: field.onSubmitted,
              onChanged: field.onChanged,
              style: TextStyle(color: colors.ink0, fontSize: 15),
              decoration: InputDecoration(
                border: InputBorder.none,
                isDense: true,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 0,
                ),
                prefixIcon: empty
                    ? null
                    : SizedBox.square(
                        dimension: 36,
                        child: Center(
                          child: UiIcon(
                            kind: UiIconKind.search,
                            size: 16,
                            color: colors.ink2,
                          ),
                        ),
                      ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 36,
                  minHeight: 36,
                ),
                suffixIcon: empty || !field.enabled
                    ? null
                    : UiPressable(
                        semanticLabel: 'Clear search',
                        onTap: onClear,
                        child: SizedBox(
                          width: 40,
                          height: 36,
                          child: Center(
                            child: UiIcon(
                              kind: UiIconKind.x,
                              size: 16,
                              color: colors.ink2,
                            ),
                          ),
                        ),
                      ),
                suffixIconConstraints: const BoxConstraints(
                  minWidth: 40,
                  minHeight: 36,
                ),
              ),
            ),
            if (empty)
              IgnorePointer(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    UiIcon(
                      kind: UiIconKind.search,
                      size: 16,
                      color: colors.ink3,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      field.placeholder,
                      style: TextStyle(color: colors.ink3, fontSize: 15),
                    ),
                  ],
                ),
              ),
          ],
        ),
      ),
    );
  }
}
