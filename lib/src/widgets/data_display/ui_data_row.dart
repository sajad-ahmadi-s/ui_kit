import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/text/ui_text.dart';

final class UiDataRow extends StatelessWidget {
  const UiDataRow({
    required this.title,
    super.key,
    this.leading,
    this.subtitle,
    this.trailing,
    this.decorated = true,
  });

  final Widget? leading;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final bool decorated;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return DecoratedBox(
      decoration: !decorated
          ? const BoxDecoration()
          : BoxDecoration(
              color: theme.colors.cream1,
              borderRadius: BorderRadius.circular(theme.radius.md),
              border: Border.all(color: theme.colors.cream2),
            ),
      child: Padding(
        padding: EdgeInsets.symmetric(
          vertical: theme.spacing.sp3,
          horizontal: theme.spacing.sp4,
        ),
        child: Row(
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
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (subtitle != null) SizedBox(height: theme.spacing.sp1),
                  if (subtitle != null)
                    UiText.caption(
                      subtitle!,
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
      ),
    );
  }
}
