import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(const UiPill(label: 'Ready'), isA<StatelessWidget>());
  });

  testWidgets('renders label and tone styles', (tester) async {
    await _pumpStatus(
      tester,
      const UiPill(label: 'Pending', tone: UiPillTone.gold, dot: true),
    );

    final hasToneDecoration = _hasToneDecoration(tester);
    final text = tester.widget<Text>(find.text('Pending'));

    expect(hasToneDecoration, isTrue);
    expect(text.style?.color, const Color(0xFF9A6B1E));
    expect(find.byType(SizedBox), findsWidgets);
  });

  testWidgets('neutral tone uses transparent background with muted text', (
    tester,
  ) async {
    await _pumpStatus(
      tester,
      const UiPill(label: 'Neutral', tone: UiPillTone.neutral),
    );

    final decoration = _firstDecoration(tester);
    final text = tester.widget<Text>(find.text('Neutral'));

    expect(decoration.color, const Color(0x00000000));
    expect(decoration.border, isNull);
    expect(text.style?.color, _theme.colors.ink2);
  });
}

bool _hasToneDecoration(WidgetTester tester) {
  return tester.widgetList<DecoratedBox>(find.byType(DecoratedBox)).any((
    decorated,
  ) {
    final decoration = decorated.decoration as BoxDecoration;
    return decoration.color == _theme.colors.goldTint;
  });
}

BoxDecoration _firstDecoration(WidgetTester tester) {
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
