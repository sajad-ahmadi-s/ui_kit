import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(const UiCountBadge(label: '3'), isA<StatelessWidget>());
  });

  testWidgets('renders label and tone color', (tester) async {
    await _pumpStatus(
      tester,
      const UiCountBadge(label: '3', tone: UiCountBadgeTone.danger),
    );

    final decoration = _decoration(tester);

    expect(find.text('3'), findsOneWidget);
    expect(decoration.color, _theme.colors.terracotta);
  });
}

BoxDecoration _decoration(WidgetTester tester) {
  final decorated = tester.widget<DecoratedBox>(find.byType(DecoratedBox));
  return decorated.decoration as BoxDecoration;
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
