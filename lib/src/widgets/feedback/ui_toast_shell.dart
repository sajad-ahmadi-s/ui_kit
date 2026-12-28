import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/theme/ui_theme_data.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';
import 'package:ui_kit/src/widgets/feedback/ui_feedback_tone.dart';

final class UiToastShell extends StatelessWidget {
  const UiToastShell({
    required this.title,
    super.key,
    this.subtitle,
    this.tone = UiFeedbackTone.success,
    this.actionLabel,
    this.onAction,
    this.onClose,
  });

  final String title;
  final String? subtitle;
  final UiFeedbackTone tone;
  final String? actionLabel;
  final VoidCallback? onAction;
  final VoidCallback? onClose;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final style = _UiToastShellStyle.from(theme, tone);

    final hasAction = actionLabel != null && onAction != null;

    return ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 420),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colors.cream1,
          borderRadius: BorderRadius.circular(theme.radius.lg),
          border: Border.all(color: theme.colors.cream2),
          boxShadow: theme.elevation.shadow3,
        ),
        child: Padding(
          padding: const EdgeInsetsDirectional.fromSTEB(14, 13, 18, 13),
          child: Row(
            mainAxisSize: MainAxisSize.max,
            children: <Widget>[
              _UiToastShellIcon(style: style),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        color: theme.colors.ink0,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w600,
                        height: 1.25,
                      ),
                    ),
                    if (subtitle != null) const SizedBox(height: 1),
                    if (subtitle != null)
                      Text(
                        subtitle!,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: theme.colors.ink3,
                          fontSize: 12,
                        ),
                      ),
                  ],
                ),
              ),
              if (hasAction) const SizedBox(width: 10),
              if (hasAction)
                _UiToastShellActionButton(
                  label: actionLabel!,
                  onPressed: onAction!,
                ),
              if (onClose != null) const SizedBox(width: 13),
              if (onClose != null)
                _UiToastShellCloseButton(onPressed: onClose!),
            ],
          ),
        ),
      ),
    );
  }
}

final class _UiToastShellIcon extends StatelessWidget {
  const _UiToastShellIcon({required this.style});

  final _UiToastShellStyle style;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return SizedBox.square(
      dimension: 32,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colors.cream0,
          borderRadius: BorderRadius.circular(theme.radius.pill),
        ),
        child: Center(
          child: UiIcon(
            kind: style.icon,
            size: 17,
            stroke: 2,
            color: style.foregroundColor,
          ),
        ),
      ),
    );
  }
}

final class _UiToastShellActionButton extends StatelessWidget {
  const _UiToastShellActionButton({
    required this.label,
    required this.onPressed,
  });

  final String label;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Semantics(
      button: true,
      label: label,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onPressed,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 2, vertical: 2),
          child: Text(
            label,
            style: TextStyle(
              color: theme.colors.terracotta,
              fontSize: 13,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

final class _UiToastShellCloseButton extends StatelessWidget {
  const _UiToastShellCloseButton({required this.onPressed});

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
            size: 15,
            stroke: 2,
            color: theme.colors.ink4,
          ),
        ),
      ),
    );
  }
}

final class _UiToastShellStyle {
  const _UiToastShellStyle({required this.foregroundColor, required this.icon});

  factory _UiToastShellStyle.from(UiThemeData theme, UiFeedbackTone tone) {
    final colors = theme.colors;

    return switch (tone) {
      UiFeedbackTone.info => _UiToastShellStyle(
        foregroundColor: colors.info,
        icon: UiIconKind.info,
      ),
      UiFeedbackTone.success => _UiToastShellStyle(
        foregroundColor: colors.success,
        icon: UiIconKind.checkCircle,
      ),
      UiFeedbackTone.warning => _UiToastShellStyle(
        foregroundColor: colors.terracotta,
        icon: UiIconKind.alert,
      ),
      UiFeedbackTone.danger => _UiToastShellStyle(
        foregroundColor: colors.terracotta,
        icon: UiIconKind.alert,
      ),
      UiFeedbackTone.ai => _UiToastShellStyle(
        foregroundColor: colors.ai3,
        icon: UiIconKind.sparkle,
      ),
    };
  }

  final Color foregroundColor;
  final UiIconKind icon;
}
