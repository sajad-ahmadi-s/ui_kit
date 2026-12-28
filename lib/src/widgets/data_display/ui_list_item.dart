import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon.dart';
import 'package:ui_kit/src/widgets/icons/ui_icon_kind.dart';
import 'package:ui_kit/src/widgets/data_display/ui_data_row.dart';

final class UiListItem extends StatelessWidget {
  const UiListItem({
    required this.title,
    super.key,
    this.leading,
    this.icon,
    this.iconColor,
    this.subtitle,
    this.trailing,
    this.decorated = true,
  });

  final Widget? leading;
  final UiIconKind? icon;
  final Color? iconColor;
  final String title;
  final String? subtitle;
  final Widget? trailing;
  final bool decorated;

  @override
  Widget build(BuildContext context) {
    final iconKind = icon;
    final listLeading =
        leading ??
        (iconKind == null
            ? null
            : _UiListItemIcon(kind: iconKind, color: iconColor));

    return UiDataRow(
      decorated: decorated,
      leading: listLeading,
      title: title,
      subtitle: subtitle,
      trailing: trailing,
    );
  }
}

final class _UiListItemIcon extends StatelessWidget {
  const _UiListItemIcon({required this.kind, required this.color});

  final UiIconKind kind;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final iconColor = color ?? theme.colors.ai3;
    final backgroundColor = color == null
        ? theme.colors.sage3
        : color!.withValues(alpha: 0.12);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(9),
      ),
      child: SizedBox.square(
        dimension: 36,
        child: Center(
          child: UiIcon(kind: kind, size: 17, stroke: 1.7, color: iconColor),
        ),
      ),
    );
  }
}
