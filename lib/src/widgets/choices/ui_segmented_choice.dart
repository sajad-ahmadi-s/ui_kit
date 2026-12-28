import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';

final class UiSegmentedChoiceOption {
  const UiSegmentedChoiceOption({required this.value, required this.label});

  final String value;
  final String label;
}

final class UiSegmentedChoice extends StatelessWidget {
  const UiSegmentedChoice({
    required this.options,
    required this.value,
    super.key,
    this.onChanged,
    this.enabled = true,
    this.filled = false,
    this.height = 44,
  }) : assert(height > 0, 'height must be greater than zero.');

  final List<UiSegmentedChoiceOption> options;
  final String value;
  final ValueChanged<String>? onChanged;
  final bool enabled;
  final bool filled;
  final double height;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final children = <Widget>[];

    for (var index = 0; index < options.length; index += 1) {
      final option = options[index];
      children.add(
        Expanded(
          child: _UiSegmentedChoiceItem(
            option: option,
            selected: option.value == value,
            filled: filled,
            enabled: enabled,
            onChanged: onChanged,
          ),
        ),
      );
    }

    return SizedBox(
      height: height,
      child: Semantics(
        enabled: enabled && onChanged != null,
        child: Opacity(
          opacity: enabled ? 1 : 0.4,
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: theme.colors.cream0,
              borderRadius: BorderRadius.circular(theme.radius.pill),
              border: Border.all(color: theme.colors.cream2),
            ),
            child: Padding(
              padding: EdgeInsets.all(theme.spacing.sp1),
              child: Row(children: children),
            ),
          ),
        ),
      ),
    );
  }
}

final class _UiSegmentedChoiceItem extends StatelessWidget {
  const _UiSegmentedChoiceItem({
    required this.option,
    required this.selected,
    required this.filled,
    required this.enabled,
    required this.onChanged,
  });

  final UiSegmentedChoiceOption option;
  final bool selected;
  final bool enabled;
  final bool filled;
  final ValueChanged<String>? onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final isInteractive = enabled && onChanged != null;

    return Semantics(
      button: true,
      selected: selected,
      enabled: isInteractive,
      child: FocusableActionDetector(
        enabled: isInteractive,
        mouseCursor: isInteractive
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: isInteractive ? () => onChanged!(option.value) : null,
          child: AnimatedContainer(
            duration: Duration.zero,
            curve: theme.motion.easeOut,
            decoration: BoxDecoration(
              color: selected
                  ? (filled ? theme.colors.primaryFill : theme.colors.cream1)
                  : const Color(0x00000000),
              borderRadius: BorderRadius.circular(theme.radius.pill),
              boxShadow: selected ? theme.elevation.shadow1 : null,
            ),
            padding: EdgeInsets.symmetric(
              vertical: filled ? 2 : 7,
              horizontal: 8,
            ),
            child: Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  option.label,
                  softWrap: false,
                  style: TextStyle(
                    color: selected && filled
                        ? theme.colors.onPrimary
                        : selected || filled
                        ? theme.colors.ink0
                        : theme.colors.ink3,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
