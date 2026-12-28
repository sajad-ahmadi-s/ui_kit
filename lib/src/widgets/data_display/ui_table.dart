import 'package:flutter/widgets.dart';

import 'package:ui_kit/src/theme/ui_theme.dart';

final class UiTable extends StatelessWidget {
  const UiTable({
    required this.columnLabels,
    required this.rows,
    super.key,
    this.columnFlexes,
    this.columnAlignments,
  });

  final List<String> columnLabels;
  final List<List<Widget>> rows;
  final List<int>? columnFlexes;
  final List<AlignmentGeometry>? columnAlignments;

  @override
  Widget build(BuildContext context) {
    assert(columnLabels.isNotEmpty, 'UiTable requires at least one column.');
    assert(
      columnFlexes == null || columnFlexes!.length == columnLabels.length,
      'columnFlexes must match columnLabels length.',
    );
    assert(
      columnFlexes == null || columnFlexes!.every((flex) => flex > 0),
      'columnFlexes must contain only positive values.',
    );
    assert(
      columnAlignments == null ||
          columnAlignments!.length == columnLabels.length,
      'columnAlignments must match columnLabels length.',
    );
    assert(
      rows.every((row) => row.length == columnLabels.length),
      'Every row must have the same number of cells as columnLabels.',
    );

    final theme = UiTheme.of(context);

    return ClipRRect(
      borderRadius: BorderRadius.circular(theme.radius.lg),
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colors.cream1,
          borderRadius: BorderRadius.circular(theme.radius.lg),
          border: Border.all(color: theme.colors.cream2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            _UiTableHeader(
              columnLabels: columnLabels,
              columnFlexes: columnFlexes,
              columnAlignments: columnAlignments,
            ),
            for (var index = 0; index < rows.length; index += 1)
              _UiTableBodyRow(
                cells: rows[index],
                columnFlexes: columnFlexes,
                columnAlignments: columnAlignments,
                hasDivider: index < rows.length - 1,
              ),
          ],
        ),
      ),
    );
  }
}

final class _UiTableHeader extends StatelessWidget {
  const _UiTableHeader({
    required this.columnLabels,
    this.columnFlexes,
    this.columnAlignments,
  });

  final List<String> columnLabels;
  final List<int>? columnFlexes;
  final List<AlignmentGeometry>? columnAlignments;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final textDirection = Directionality.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colors.cream0,
        border: Border(bottom: BorderSide(color: theme.colors.cream2)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 13, horizontal: 20),
        child: Row(
          children: <Widget>[
            for (var index = 0; index < columnLabels.length; index += 1)
              Expanded(
                flex: columnFlexes?[index] ?? 1,
                child: Align(
                  alignment:
                      columnAlignments?[index] ??
                      AlignmentDirectional.centerStart,
                  child: Text(
                    columnLabels[index],
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: _textAlignForAlignment(
                      columnAlignments?[index],
                      textDirection,
                    ),
                    style: TextStyle(
                      color: theme.colors.ink3,
                      fontSize: 10,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 1.6,
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

final class _UiTableBodyRow extends StatelessWidget {
  const _UiTableBodyRow({
    required this.cells,
    required this.hasDivider,
    this.columnFlexes,
    this.columnAlignments,
  });

  final List<Widget> cells;
  final bool hasDivider;
  final List<int>? columnFlexes;
  final List<AlignmentGeometry>? columnAlignments;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        border: hasDivider
            ? Border(bottom: BorderSide(color: theme.colors.cream2))
            : null,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 20),
        child: DefaultTextStyle(
          style: TextStyle(color: theme.colors.ink1, fontSize: 13.5),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              for (var index = 0; index < cells.length; index += 1)
                Expanded(
                  flex: columnFlexes?[index] ?? 1,
                  child: Align(
                    alignment:
                        columnAlignments?[index] ??
                        AlignmentDirectional.centerStart,
                    child: cells[index],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

TextAlign _textAlignForAlignment(
  AlignmentGeometry? alignment,
  TextDirection textDirection,
) {
  return switch ((alignment ?? AlignmentDirectional.centerStart).resolve(
    textDirection,
  )) {
    Alignment.bottomRight ||
    Alignment.centerRight ||
    Alignment.topRight => TextAlign.right,
    Alignment.bottomCenter ||
    Alignment.center ||
    Alignment.topCenter => TextAlign.center,
    _ => TextAlign.left,
  };
}
