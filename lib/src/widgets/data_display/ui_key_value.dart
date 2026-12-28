import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';
import 'package:ui_kit/src/tokens/ui_typography.dart';

final class UiKeyValue extends StatelessWidget {
  const UiKeyValue({
    required this.label,
    required this.value,
    super.key,
    this.description,
    this.mono = false,
  });

  final String label;
  final String value;
  final String? description;
  final bool mono;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final valueStyle = TextStyle(
      color: theme.colors.ink0,
      fontSize: 13.5,
      fontWeight: FontWeight.w500,
      fontFamily: mono ? UiTypography.jetBrainsMonoFontFamily : null,
      package: mono ? UiTypography.fontPackage : null,
    );

    return SizedBox(
      width: double.infinity,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: theme.spacing.sp3),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Expanded(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: theme.colors.ink2, fontSize: 13),
                  ),
                  if (description != null) SizedBox(height: theme.spacing.sp1),
                  if (description != null)
                    Text(
                      description!,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: theme.colors.ink3, fontSize: 12),
                    ),
                ],
              ),
            ),
            SizedBox(width: theme.spacing.sp4),
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Text(
                  value,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: valueStyle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

final class UiKeyValueRow {
  const UiKeyValueRow({
    required this.label,
    required this.value,
    this.mono = false,
  });

  final String label;
  final String value;
  final bool mono;
}

final class UiKeyValueList extends StatelessWidget {
  const UiKeyValueList({required this.rows, super.key});

  final List<UiKeyValueRow> rows;

  @override
  Widget build(BuildContext context) {
    assert(rows.isNotEmpty, 'UiKeyValueList requires at least one row.');
    return SizedBox(
      width: double.infinity,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          for (var index = 0; index < rows.length; index += 1)
            _UiKeyValueListRow(
              row: rows[index],
              hasDivider: index < rows.length - 1,
            ),
        ],
      ),
    );
  }
}

final class _UiKeyValueListRow extends StatelessWidget {
  const _UiKeyValueListRow({required this.row, required this.hasDivider});

  final UiKeyValueRow row;
  final bool hasDivider;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final valueStyle = TextStyle(
      color: theme.colors.ink0,
      fontSize: 13.5,
      fontWeight: FontWeight.w500,
      fontFamily: row.mono ? UiTypography.jetBrainsMonoFontFamily : null,
      package: row.mono ? UiTypography.fontPackage : null,
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        border: hasDivider
            ? Border(bottom: BorderSide(color: theme.colors.cream2))
            : null,
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: theme.spacing.sp3),
        child: Row(
          children: <Widget>[
            Expanded(
              child: Text(
                row.label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: theme.colors.ink3, fontSize: 13),
              ),
            ),
            SizedBox(width: theme.spacing.sp4),
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerEnd,
                child: Text(
                  row.value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.end,
                  style: valueStyle,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
