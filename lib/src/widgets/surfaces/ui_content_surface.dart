import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/text/ui_text.dart';
import 'package:ui_kit/src/widgets/surfaces/ui_surface.dart';

final class UiContentSurface extends StatelessWidget {
  const UiContentSurface({
    required this.child,
    super.key,
    this.title,
    this.subtitle,
    this.trailing,
  });

  final String? title;
  final String? subtitle;
  final Widget child;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final hasHeading = title != null || subtitle != null;
    final hasHeader = hasHeading || trailing != null;

    return UiSurface(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          if (hasHeader)
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                if (hasHeading)
                  Expanded(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        if (title != null) UiText.h3(title!),
                        if (title != null && subtitle != null)
                          SizedBox(height: theme.spacing.sp1),
                        if (subtitle != null) UiText.small(subtitle!),
                      ],
                    ),
                  )
                else
                  const Spacer(),
                if (trailing != null && hasHeading)
                  SizedBox(width: theme.spacing.sp4),
                ?trailing,
              ],
            ),
          if (hasHeader) SizedBox(height: theme.spacing.sp4),
          child,
        ],
      ),
    );
  }
}
