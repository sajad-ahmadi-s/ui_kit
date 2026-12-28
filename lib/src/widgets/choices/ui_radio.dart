import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/text/ui_text.dart';

final class UiRadio extends StatelessWidget {
  const UiRadio({
    required this.selected,
    super.key,
    this.onPressed,
    this.label,
    this.enabled = true,
  });

  final bool selected;
  final VoidCallback? onPressed;
  final String? label;
  final bool enabled;

  @override
  Widget build(BuildContext context) {
    final isInteractive = enabled && onPressed != null;

    return Semantics(
      checked: selected,
      inMutuallyExclusiveGroup: true,
      enabled: isInteractive,
      child: Opacity(
        opacity: enabled ? 1 : 0.4,
        child: FocusableActionDetector(
          enabled: isInteractive,
          mouseCursor: isInteractive
              ? SystemMouseCursors.click
              : SystemMouseCursors.basic,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: isInteractive ? onPressed : null,
            child: _UiRadioContent(selected: selected, label: label),
          ),
        ),
      ),
    );
  }
}

final class _UiRadioContent extends StatelessWidget {
  const _UiRadioContent({required this.selected, required this.label});

  final bool selected;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AnimatedContainer(
          duration: theme.motion.fast,
          curve: theme.motion.easeOut,
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: theme.colors.cream1,
            shape: BoxShape.circle,
            border: Border.all(
              color: selected ? theme.colors.sage0 : theme.colors.creamShadow,
              width: 1.5,
            ),
          ),
          child: selected
              ? Center(
                  child: AnimatedContainer(
                    duration: theme.motion.fast,
                    curve: theme.motion.easeOut,
                    width: 9,
                    height: 9,
                    decoration: BoxDecoration(
                      color: theme.colors.sage0,
                      shape: BoxShape.circle,
                    ),
                  ),
                )
              : null,
        ),
        if (label != null) SizedBox(width: theme.spacing.sp2 + 2),
        if (label != null) UiText.body(label!, color: theme.colors.ink1),
      ],
    );
  }
}
