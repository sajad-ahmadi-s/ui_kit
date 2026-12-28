import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/text/ui_text.dart';
import 'package:ui_kit/src/widgets/surfaces/ui_surface.dart';

final class UiSurfaceRow extends StatelessWidget {
  const UiSurfaceRow({
    required this.leading,
    required this.title,
    super.key,
    this.subtitle,
    this.trailing,
  });

  final Widget leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return UiSurface(
      variant: UiSurfaceVariant.row,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          leading,
          SizedBox(width: theme.spacing.sp3),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                UiText.body(title, color: theme.colors.ink0),
                if (subtitle != null) SizedBox(height: theme.spacing.sp1),
                if (subtitle != null) UiText.caption(subtitle!),
              ],
            ),
          ),
          if (trailing != null) SizedBox(width: theme.spacing.sp3),
          ?trailing,
        ],
      ),
    );
  }
}
