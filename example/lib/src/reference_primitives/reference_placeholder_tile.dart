import 'package:flutter/widgets.dart';
import 'package:ui_kit/ui_kit.dart';

import 'reference_demo_tile.dart';

final class ReferencePlaceholderTile extends StatelessWidget {
  const ReferencePlaceholderTile({required this.label, super.key});

  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return ReferenceDemoTile(
      label: label,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colors.surfaceMute,
          borderRadius: BorderRadius.circular(theme.radius.sm),
          border: Border.all(color: theme.colors.cream2),
        ),
        child: Padding(
          padding: EdgeInsets.all(theme.spacing.sp4),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Text(
                label,
                style: TextStyle(
                  color: theme.colors.ink0,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: theme.spacing.sp2),
              Text(
                'Not implemented in Flutter package yet',
                style: TextStyle(
                  color: theme.colors.ink3,
                  fontSize: 12.5,
                  height: 1.4,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
