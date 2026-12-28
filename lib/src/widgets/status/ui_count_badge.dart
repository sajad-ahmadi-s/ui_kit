import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/tokens/ui_colors.dart';

enum UiCountBadgeTone { neutral, ai, danger, primary }

final class UiCountBadge extends StatelessWidget {
  const UiCountBadge({
    required this.label,
    super.key,
    this.tone = UiCountBadgeTone.neutral,
  });

  final String label;
  final UiCountBadgeTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final color = switch (tone) {
      UiCountBadgeTone.primary => theme.colors.primaryFill,
      UiCountBadgeTone.ai => theme.colors.ai3,
      UiCountBadgeTone.danger => theme.colors.terracotta,
      UiCountBadgeTone.neutral => theme.colors.sage0,
    };

    return DecoratedBox(
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(9),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(minWidth: 18, minHeight: 18),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5),
          child: Align(
            alignment: Alignment.center,
            widthFactor: 1,
            heightFactor: 1,
            child: Text(
              label,
              style: TextStyle(
                color: UiColors.onSolid(color),
                fontSize: 10.5,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
