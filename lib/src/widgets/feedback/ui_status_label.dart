import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/theme/ui_theme_data.dart';

enum UiStatusLabelTone { neutral, success, gold, warning, danger, info, ai }

final class UiStatusLabel extends StatelessWidget {
  const UiStatusLabel({
    required this.label,
    super.key,
    this.tone = UiStatusLabelTone.neutral,
    this.showDot = false,
    this.alignment = AlignmentDirectional.centerStart,
  });

  final String label;
  final UiStatusLabelTone tone;
  final bool showDot;
  final AlignmentGeometry alignment;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final style = _UiStatusLabelStyle.from(theme, tone);

    return Align(
      alignment: alignment,
      widthFactor: 1,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: style.backgroundColor,
          borderRadius: BorderRadius.circular(theme.radius.pill),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 11),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              if (showDot) _UiStatusLabelDot(color: style.foregroundColor),
              if (showDot) const SizedBox(width: 6),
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
      ),
    );
  }
}

final class _UiStatusLabelDot extends StatelessWidget {
  const _UiStatusLabelDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: 6,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(3),
        ),
      ),
    );
  }
}

final class _UiStatusLabelStyle {
  const _UiStatusLabelStyle({
    required this.backgroundColor,
    required this.foregroundColor,
  });

  factory _UiStatusLabelStyle.from(UiThemeData theme, UiStatusLabelTone tone) {
    final colors = theme.colors;

    return switch (tone) {
      UiStatusLabelTone.neutral => _UiStatusLabelStyle(
        backgroundColor: colors.cream0,
        foregroundColor: colors.ink2,
      ),
      UiStatusLabelTone.success => _UiStatusLabelStyle(
        backgroundColor: colors.successTint,
        foregroundColor: colors.success,
      ),
      UiStatusLabelTone.gold => _UiStatusLabelStyle(
        backgroundColor: colors.goldTint,
        foregroundColor: const Color(0xFF9A6B1E),
      ),
      UiStatusLabelTone.warning => _UiStatusLabelStyle(
        backgroundColor: colors.terracottaTint,
        foregroundColor: colors.terracotta,
      ),
      UiStatusLabelTone.danger => _UiStatusLabelStyle(
        backgroundColor: colors.terracottaTint,
        foregroundColor: colors.terracotta,
      ),
      UiStatusLabelTone.info => _UiStatusLabelStyle(
        backgroundColor: colors.infoTint,
        foregroundColor: colors.info,
      ),
      UiStatusLabelTone.ai => _UiStatusLabelStyle(
        backgroundColor: colors.aiTint,
        foregroundColor: colors.ai3,
      ),
    };
  }

  final Color backgroundColor;
  final Color foregroundColor;
}
