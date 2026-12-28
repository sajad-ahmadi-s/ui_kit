import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(const UiTag(label: 'Design'), isA<StatelessWidget>());
  });

  testWidgets('renders label and optional remove button', (tester) async {
    var removeCount = 0;

    await _pumpStatus(
      tester,
      UiTag(
        label: 'Design',
        onRemove: () {
          removeCount += 1;
        },
      ),
    );

    expect(find.text('Design'), findsOneWidget);
    expect(_iconFinder(UiIconKind.x), findsOneWidget);

    await tester.tap(_iconFinder(UiIconKind.x));

    expect(removeCount, 1);

    await _pumpStatus(tester, const UiTag(label: 'Design'));

    expect(_iconFinder(UiIconKind.x), findsNothing);
  });
}

Finder _iconFinder(UiIconKind kind) {
  return find.byWidgetPredicate(
    (widget) => widget is UiIcon && widget.kind == kind,
  );
}

Future<void> _pumpStatus(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    UiTheme(
      data: _theme,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: child),
      ),
    ),
  );
}
