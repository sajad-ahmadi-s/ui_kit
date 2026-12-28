import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(const UiStepper(value: 2), isA<StatelessWidget>());
  });

  testWidgets('renders value and emits increment/decrement', (tester) async {
    int? changed;

    await _pumpStepper(
      tester,
      UiStepper(
        value: 2,
        min: 0,
        max: 5,
        onChanged: (value) {
          changed = value;
        },
      ),
    );

    expect(find.text('2'), findsOneWidget);

    await tester.tap(find.bySemanticsLabel('Increase value'));
    expect(changed, 3);

    await tester.tap(find.bySemanticsLabel('Decrease value'));
    expect(changed, 1);
  });

  testWidgets('honors min and max disabled behavior', (tester) async {
    int? changed;

    await _pumpStepper(
      tester,
      UiStepper(
        value: 0,
        min: 0,
        max: 1,
        onChanged: (value) {
          changed = value;
        },
      ),
    );

    await tester.tap(find.bySemanticsLabel('Decrease value'));
    expect(changed, isNull);

    await tester.tap(find.bySemanticsLabel('Increase value'));
    expect(changed, 1);
  });
}

Future<void> _pumpStepper(WidgetTester tester, Widget child) async {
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
