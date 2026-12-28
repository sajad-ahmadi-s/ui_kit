import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/text/ui_text.dart';

/// Generic visual-only section header.
///
/// Callers own actions, expansion state, routing, and section behavior.
final class UiSectionHeader extends StatelessWidget {
  const UiSectionHeader({
    required this.title,
    super.key,
    this.subtitle,
    this.leading,
    this.trailing,
    this.dense = false,
    this.textAlign = TextAlign.start,
  });

  final String title;
  final String? subtitle;
  final Widget? leading;
  final Widget? trailing;
  final bool dense;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final verticalPadding = dense ? theme.spacing.sp1 : theme.spacing.sp2;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: verticalPadding),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          ?leading,
          if (leading != null) SizedBox(width: theme.spacing.sp3),
          Expanded(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                UiText.body(
                  title,
                  color: theme.colors.ink0,
                  textAlign: textAlign,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                if (subtitle != null) SizedBox(height: theme.spacing.sp1),
                if (subtitle != null)
                  UiText.caption(
                    subtitle!,
                    textAlign: textAlign,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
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
