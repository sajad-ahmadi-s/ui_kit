import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/text/ui_text.dart';

final class UiToggle extends StatelessWidget {
  const UiToggle({
    required this.value,
    super.key,
    this.onChanged,
    this.label,
    this.enabled = true,
    this.activeColor,
  });

  final bool value;
  final ValueChanged<bool>? onChanged;
  final String? label;
  final bool enabled;
  final Color? activeColor;

  @override
  Widget build(BuildContext context) {
    final isInteractive = enabled && onChanged != null;

    return Semantics(
      toggled: value,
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
            onTap: isInteractive ? () => onChanged!(!value) : null,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 10),
              child: _UiToggleContent(
                value: value,
                label: label,
                activeColor: activeColor,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

final class _UiToggleContent extends StatelessWidget {
  const _UiToggleContent({
    required this.value,
    required this.label,
    this.activeColor,
  });

  final bool value;
  final String? label;
  final Color? activeColor;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        AnimatedContainer(
          duration: theme.motion.fast,
          curve: theme.motion.easeOut,
          width: 44,
          height: 26,
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            color: value
                ? activeColor ?? theme.colors.ai3
                : theme.colors.creamShadow,
            borderRadius: BorderRadius.circular(13),
          ),
          child: AnimatedAlign(
            duration: theme.motion.fast,
            curve: theme.motion.easeOut,
            alignment: value
                ? AlignmentDirectional.centerEnd
                : AlignmentDirectional.centerStart,
            child: const DecoratedBox(
              decoration: BoxDecoration(
                color: Color(0xFFFFFFFF),
                shape: BoxShape.circle,
                boxShadow: <BoxShadow>[
                  BoxShadow(
                    color: Color.fromRGBO(0, 0, 0, 0.25),
                    offset: Offset(0, 1),
                    blurRadius: 3,
                  ),
                ],
              ),
              child: SizedBox.square(dimension: 20),
            ),
          ),
        ),
        if (label != null) SizedBox(width: theme.spacing.sp3),
        if (label != null)
          Flexible(child: UiText.body(label!, color: theme.colors.ink1)),
      ],
    );
  }
}
