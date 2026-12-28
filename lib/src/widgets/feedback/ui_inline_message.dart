import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/theme/ui_theme_data.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';
import 'package:ui_kit/src/widgets/feedback/ui_feedback_tone.dart';

final class UiInlineMessage extends StatelessWidget {
  const UiInlineMessage({
    required this.title,
    super.key,
    this.message,
    this.child,
    this.tone = UiFeedbackTone.info,
    this.onClose,
  });

  final String title;
  final String? message;
  final Widget? child;
  final UiFeedbackTone tone;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final style = _UiInlineMessageStyle.from(theme, tone);
    final body = child ?? (message == null ? null : Text(message!));

    return DecoratedBox(
      decoration: BoxDecoration(
        color: style.backgroundColor,
        borderRadius: BorderRadius.circular(theme.radius.md),
        border: Border.all(
          color: style.foregroundColor.withValues(alpha: 0.14),
        ),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.only(top: 1),
              child: UiIcon(
                kind: style.icon,
                size: 18,
                stroke: 1.9,
                color: style.foregroundColor,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    title,
                    style: TextStyle(
                      color: theme.colors.ink0,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  if (body != null) const SizedBox(height: 2),
                  if (body != null)
                    DefaultTextStyle(
                      style: TextStyle(
                        color: theme.colors.ink1,
                        fontSize: 13,
                        height: 1.5,
                      ),
                      child: body,
                    ),
                ],
              ),
            ),
            if (onClose != null) const SizedBox(width: 12),
            if (onClose != null)
              _UiInlineMessageCloseButton(onPressed: onClose!),
          ],
        ),
      ),
    );
  }
}

final class _UiInlineMessageCloseButton extends StatelessWidget {
  const _UiInlineMessageCloseButton({required this.onPressed});

  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Semantics(
      button: true,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.all(2),
          child: UiIcon(
            kind: UiIconKind.x,
            size: 16,
            stroke: 2,
            color: theme.colors.ink3,
          ),
        ),
      ),
    );
  }
}

final class _UiInlineMessageStyle {
  const _UiInlineMessageStyle({
    required this.backgroundColor,
    required this.foregroundColor,
    required this.icon,
  });

  factory _UiInlineMessageStyle.from(
    UiThemeData theme,
    UiFeedbackTone tone,
  ) {
    final colors = theme.colors;

    return switch (tone) {
      UiFeedbackTone.info => _UiInlineMessageStyle(
        backgroundColor: colors.infoTint,
        foregroundColor: colors.info,
        icon: UiIconKind.info,
      ),
      UiFeedbackTone.success => _UiInlineMessageStyle(
        backgroundColor: colors.successTint,
        foregroundColor: colors.success,
        icon: UiIconKind.checkCircle,
      ),
      UiFeedbackTone.warning => _UiInlineMessageStyle(
        backgroundColor: colors.terracottaTint,
        foregroundColor: colors.terracotta,
        icon: UiIconKind.alert,
      ),
      UiFeedbackTone.danger => _UiInlineMessageStyle(
        backgroundColor: colors.terracottaTint,
        foregroundColor: colors.terracotta,
        icon: UiIconKind.alert,
      ),
      UiFeedbackTone.ai => _UiInlineMessageStyle(
        backgroundColor: colors.aiTint,
        foregroundColor: colors.ai3,
        icon: UiIconKind.sparkle,
      ),
    };
  }

  final Color backgroundColor;
  final Color foregroundColor;
  final UiIconKind icon;
}
