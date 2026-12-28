import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(const UiProgressRing(value: 0.5), isA<StatelessWidget>());
  });

  testWidgets('renders clamped percent label', (tester) async {
    await _pumpProgressRing(tester, const UiProgressRing(value: 1.7));

    expect(_richTextValue(tester), '100%');

    await _pumpProgressRing(tester, const UiProgressRing(value: -0.3));

    expect(_richTextValue(tester), '0%');
  });

  testWidgets('renders custom label override', (tester) async {
    await _pumpProgressRing(
      tester,
      const UiProgressRing(value: 0.4, label: 'Ready'),
    );

    expect(find.text('Ready'), findsOneWidget);
    expect(find.byType(CustomPaint), findsOneWidget);
  });
}

Future<void> _pumpProgressRing(WidgetTester tester, Widget child) async {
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

String _richTextValue(WidgetTester tester) {
  final richText = tester.widget<RichText>(find.byType(RichText));
  return richText.text.toPlainText();
}
