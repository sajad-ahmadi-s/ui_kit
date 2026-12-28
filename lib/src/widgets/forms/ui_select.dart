import 'package:material_ui/material_ui.dart'
    show PopupMenuItem, RelativeRect, RoundedRectangleBorder, showMenu;
import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/tokens/ui_typography.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';
import 'package:ui_kit/src/widgets/forms/ui_select_entry.dart';

final class UiSelectOption {
  const UiSelectOption({
    required this.value,
    required this.label,
    this.leading,
  });

  final String value;
  final String label;
  final Widget? leading;
}

final class UiSelect extends StatelessWidget {
  const UiSelect({
    required this.value,
    required this.options,
    super.key,
    this.label,
    this.hint,
    this.error,
    this.onChanged,
    this.enabled = true,
  });

  final String? label;
  final String value;
  final List<UiSelectOption> options;
  final String? hint;
  final String? error;
  final ValueChanged<String>? onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final selectedOption = options.where((option) => option.value == value);
    final selectedLabel = selectedOption.isEmpty
        ? value
        : selectedOption.first.label;
    final isInteractive = enabled && onChanged != null && options.isNotEmpty;

    return Builder(
      builder: (context) {
        return UiSelectEntry(
          label: label,
          value: selectedLabel,
          hint: hint,
          error: error,
          enabled: enabled,
          onPressed: isInteractive ? () => _showOptions(context) : null,
        );
      },
    );
  }

  Future<void> _showOptions(BuildContext anchorContext) async {
    if (onChanged == null) {
      return;
    }

    final anchorRenderObject = anchorContext.findRenderObject();
    final overlayRenderObject = Overlay.maybeOf(
      anchorContext,
    )?.context.findRenderObject();
    if (anchorRenderObject is! RenderBox || overlayRenderObject is! RenderBox) {
      return;
    }

    final theme = UiTheme.of(anchorContext);
    final isRtl = Directionality.of(anchorContext) == TextDirection.rtl;
    final anchorRect = Rect.fromPoints(
      anchorRenderObject.localToGlobal(
        Offset.zero,
        ancestor: overlayRenderObject,
      ),
      anchorRenderObject.localToGlobal(
        anchorRenderObject.size.bottomRight(Offset.zero),
        ancestor: overlayRenderObject,
      ),
    );

    final selectedValue = await showMenu<String>(
      context: anchorContext,
      position: RelativeRect.fromRect(
        anchorRect,
        Offset.zero & overlayRenderObject.size,
      ),
      initialValue: value,
      color: theme.colors.cream1,
      elevation: 0,
      shadowColor: const Color.fromRGBO(19, 23, 34, 0.14),
      surfaceTintColor: const Color(0x00000000),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(theme.radius.md),
        side: BorderSide(color: theme.colors.cream2),
      ),
      menuPadding: const EdgeInsets.symmetric(vertical: 4),
      constraints: const BoxConstraints(minWidth: 210),
      items: options.map((option) {
        final isSelected = option.value == value;

        return PopupMenuItem<String>(
          value: option.value,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          height: 42,
          child: Row(
            children: <Widget>[
              if (option.leading != null) ...[
                option.leading!,
                const SizedBox(width: 10),
              ],
              Expanded(
                child: Text(
                  option.label,
                  style: TextStyle(
                    color: theme.colors.ink1,
                    fontFamily: isRtl
                        ? UiTypography.rtlFontFamily
                        : UiTypography.interTightFontFamily,
                    package: UiTypography.fontPackage,
                    fontSize: 13.5,
                  ),
                ),
              ),
              if (isSelected)
                UiIcon(
                  kind: UiIconKind.check,
                  size: 14,
                  stroke: 2.4,
                  color: theme.colors.sage0,
                ),
            ],
          ),
        );
      }).toList(),
    );

    if (selectedValue == null || selectedValue == value) {
      return;
    }

    onChanged!(selectedValue);
  }
}
