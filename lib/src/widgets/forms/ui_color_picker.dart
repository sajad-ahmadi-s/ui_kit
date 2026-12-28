import 'package:flutter/widgets.dart';
import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/effects/ui_pressable.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';
import 'package:ui_kit/src/widgets/text/ui_text.dart';

final class UiColorOption {
  const UiColorOption({required this.value, required this.label, this.color});
  final String value;
  final String label;

  /// Null represents the theme's own palette rather than a fixed color.
  final Color? color;
}

final class UiColorPicker extends StatelessWidget {
  const UiColorPicker({
    super.key,
    required this.label,
    required this.value,
    required this.options,
    required this.onChanged,
    this.enabled = true,
  });
  final String label;
  final String value;
  final List<UiColorOption> options;
  final ValueChanged<String> onChanged;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: theme.spacing.sp2,
      children: [
        UiText.eyebrow(label),
        LayoutBuilder(
          builder: (context, constraints) => Wrap(
            spacing: theme.spacing.sp2,
            runSpacing: theme.spacing.sp2,
            children: [
              for (final option in options)
                ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: constraints.maxWidth),
                  child: _ColorChoice(
                    option: option,
                    selected: option.value == value,
                    enabled: enabled,
                    onPressed: () => onChanged(option.value),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ColorChoice extends StatelessWidget {
  const _ColorChoice({
    required this.option,
    required this.selected,
    required this.enabled,
    required this.onPressed,
  });
  final UiColorOption option;
  final bool selected;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final colors = theme.colors;
    return Semantics(
      label: option.label,
      checked: selected,
      inMutuallyExclusiveGroup: true,
      enabled: enabled,
      onTap: enabled ? onPressed : null,
      excludeSemantics: true,
      child: UiPressable(
        enabled: enabled,
        onTap: onPressed,
        excludeFromSemantics: true,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: selected ? colors.aiTint : colors.cream1,
            borderRadius: BorderRadius.circular(theme.radius.md),
            border: Border.all(
              color: selected ? colors.primary : colors.cream2,
              width: 2,
            ),
          ),
          child: Padding(
            padding: EdgeInsets.all(theme.spacing.sp3),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              spacing: theme.spacing.sp2,
              children: [
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: option.color ?? colors.surfaceMute,
                    shape: BoxShape.circle,
                  ),
                  child: SizedBox.square(
                    dimension: 24,
                    child: option.color == null
                        ? UiIcon(
                            kind: UiIconKind.sparkle,
                            size: 16,
                            color: colors.ink0,
                          )
                        : null,
                  ),
                ),
                Flexible(child: UiText.body(option.label)),
                SizedBox.square(
                  dimension: 16,
                  child: selected
                      ? UiIcon(
                          kind: UiIconKind.check,
                          size: 16,
                          color: colors.primary,
                        )
                      : null,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
