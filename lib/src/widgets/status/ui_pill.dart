import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/theme/ui_theme_data.dart';

enum UiPillTone { neutral, success, gold, warning, info, ai }

final class UiPill extends StatelessWidget {
  const UiPill({
    required this.label,
    super.key,
    this.tone = UiPillTone.neutral,
    this.dot = false,
  });

  final String label;
  final UiPillTone tone;
  final bool dot;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final style = _UiPillStyle.from(theme, tone);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: style.backgroundColor,
        borderRadius: BorderRadius.circular(theme.radius.pill),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 11),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            if (dot)
              SizedBox.square(
                dimension: 6,
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    color: style.foregroundColor,
                    borderRadius: BorderRadius.circular(3),
                  ),
                ),
              ),
            if (dot) const SizedBox(width: 6),
            Text(
              label,
              softWrap: false,
              style: TextStyle(
                color: style.foregroundColor,
                fontSize: 11.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.115,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final class _UiPillStyle {
  const _UiPillStyle({
    required this.backgroundColor,
    required this.foregroundColor,
  });

  factory _UiPillStyle.from(
    UiThemeData theme,
    UiPillTone tone,
  ) {
    final colors = theme.colors;

    return switch (tone) {
      UiPillTone.neutral => _UiPillStyle(
        backgroundColor: const Color(0x00000000),
        foregroundColor: colors.ink2,
      ),
      UiPillTone.success => _UiPillStyle(
        backgroundColor: colors.successTint,
        foregroundColor: colors.success,
      ),
      UiPillTone.gold => _UiPillStyle(
        backgroundColor: colors.goldTint,
        foregroundColor: const Color(0xFF9A6B1E),
      ),
      UiPillTone.warning => _UiPillStyle(
        backgroundColor: colors.terracottaTint,
        foregroundColor: colors.terracotta,
      ),
      UiPillTone.info => _UiPillStyle(
        backgroundColor: colors.infoTint,
        foregroundColor: colors.info,
      ),
      UiPillTone.ai => _UiPillStyle(
        backgroundColor: colors.aiTint,
        foregroundColor: colors.ai3,
      ),
    };
  }

  final Color backgroundColor;
  final Color foregroundColor;
}
