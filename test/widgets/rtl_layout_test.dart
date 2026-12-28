import 'package:material_ui/material_ui.dart' show Material, MaterialApp;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

const _theme = UiThemeData.paper();

void main() {
  testWidgets('pagination uses direction-aware previous and next icons', (
    tester,
  ) async {
    await _pump(
      tester,
      const UiPagination(currentPage: 2, totalPages: 3),
      textDirection: TextDirection.rtl,
    );

    final icons = tester.widgetList<UiIcon>(find.byType(UiIcon)).toList();
    expect(icons.first.kind, UiIconKind.right);
    expect(icons.last.kind, UiIconKind.left);
  });

  testWidgets('toggle thumb uses the logical start and end in RTL', (
    tester,
  ) async {
    await _pump(
      tester,
      const UiToggle(value: true),
      textDirection: TextDirection.rtl,
    );

    final thumb = find.byWidgetPredicate(
      (widget) =>
          widget is DecoratedBox &&
          widget.decoration is BoxDecoration &&
          (widget.decoration as BoxDecoration).shape == BoxShape.circle,
    );
    expect(thumb, findsOneWidget);
    expect(tester.getCenter(thumb).dx, greaterThan(100));
  });
}

Future<void> _pump(
  WidgetTester tester,
  Widget child, {
  required TextDirection textDirection,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Material(
        child: UiTheme(
          data: _theme,
          child: Directionality(
            textDirection: textDirection,
            child: Center(child: SizedBox(width: 320, child: child)),
          ),
        ),
      ),
    ),
  );
}
