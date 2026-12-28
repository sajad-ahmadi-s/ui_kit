import 'package:material_ui/material_ui.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';

final class UiTooltip extends StatelessWidget {
  const UiTooltip({
    required this.message,
    required this.child,
    super.key,
    this.waitDuration,
    this.showDuration,
  });

  final String message;
  final Widget child;
  final Duration? waitDuration;
  final Duration? showDuration;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Tooltip(
      message: message,
      waitDuration: waitDuration,
      showDuration: showDuration,
      decoration: BoxDecoration(
        color: theme.colors.ink0,
        borderRadius: BorderRadius.circular(theme.radius.sm),
        boxShadow: theme.elevation.shadow2,
      ),
      padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
      textStyle: const TextStyle(
        color: Color(0xFFFFFFFF),
        fontSize: 11.5,
        fontWeight: FontWeight.w500,
      ),
      child: child,
    );
  }
}
