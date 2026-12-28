import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';

final class UiEmptyState extends StatelessWidget {
  const UiEmptyState({
    required this.title,
    super.key,
    this.subtitle,
    this.icon = UiIconKind.folder,
    this.action,
  });

  final String title;
  final String? subtitle;
  final UiIconKind icon;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 24),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          SizedBox.square(
            dimension: 60,
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: theme.colors.cream0,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: theme.colors.cream2),
              ),
              child: Center(
                child: UiIcon(
                  kind: icon,
                  size: 28,
                  stroke: 1.5,
                  color: theme.colors.ink3,
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: theme.colors.ink0,
              fontSize: 19,
              fontWeight: FontWeight.w600,
            ),
          ),
          if (subtitle != null) const SizedBox(height: 6),
          if (subtitle != null)
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 300),
              child: Text(
                subtitle!,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: theme.colors.ink3,
                  fontSize: 13.5,
                  height: 1.5,
                ),
              ),
            ),
          if (action != null) const SizedBox(height: 20),
          ?action,
        ],
      ),
    );
  }
}
