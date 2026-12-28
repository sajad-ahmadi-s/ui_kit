import 'package:flutter/widgets.dart';

final class ReferenceGrid extends StatelessWidget {
  const ReferenceGrid({
    required this.children,
    super.key,
    this.minItemWidth = 280,
    this.gap = 14,
    this.equalHeightsPerRow = false,
    this.itemHeight,
  });

  final List<Widget> children;
  final double minItemWidth;
  final double gap;
  final bool equalHeightsPerRow;
  final double? itemHeight;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        var columnCount = (constraints.maxWidth / minItemWidth).floor();
        if (columnCount < 1) {
          columnCount = 1;
        }

        final totalGap = gap * (columnCount - 1);
        final itemWidth = (constraints.maxWidth - totalGap) / columnCount;

        if (equalHeightsPerRow) {
          final rows = <List<Widget>>[];
          final tableColumnWidths = <int, TableColumnWidth>{};

          for (var index = 0; index < children.length; index += columnCount) {
            final rowEnd = (index + columnCount < children.length)
                ? index + columnCount
                : children.length;
            rows.add(children.sublist(index, rowEnd));
          }
          for (
            var columnIndex = 0;
            columnIndex < columnCount;
            columnIndex += 1
          ) {
            tableColumnWidths[columnIndex * 2] = FixedColumnWidth(itemWidth);
            if (columnIndex < columnCount - 1) {
              tableColumnWidths[(columnIndex * 2) + 1] = FixedColumnWidth(gap);
            }
          }

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              for (
                var rowIndex = 0;
                rowIndex < rows.length;
                rowIndex += 1
              ) ...<Widget>[
                if (rowIndex > 0) SizedBox(height: gap),
                Table(
                  columnWidths: tableColumnWidths,
                  children: <TableRow>[
                    TableRow(
                      children: <Widget>[
                        for (
                          var columnIndex = 0;
                          columnIndex < columnCount;
                          columnIndex += 1
                        ) ...<Widget>[
                          TableCell(
                            verticalAlignment:
                                TableCellVerticalAlignment.intrinsicHeight,
                            child: columnIndex < rows[rowIndex].length
                                ? _ReferenceGridItem(
                                    height: itemHeight,
                                    child: rows[rowIndex][columnIndex],
                                  )
                                : const SizedBox.shrink(),
                          ),
                          if (columnIndex < columnCount - 1)
                            SizedBox(width: gap),
                        ],
                      ],
                    ),
                  ],
                ),
              ],
            ],
          );
        }

        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: <Widget>[
            for (final child in children)
              SizedBox(
                width: itemWidth,
                child: _ReferenceGridItem(height: itemHeight, child: child),
              ),
          ],
        );
      },
    );
  }
}

final class _ReferenceGridItem extends StatelessWidget {
  const _ReferenceGridItem({required this.child, required this.height});

  final Widget child;
  final double? height;

  @override
  Widget build(BuildContext context) {
    if (height == null) {
      return child;
    }

    return SizedBox(height: height, child: child);
  }
}
