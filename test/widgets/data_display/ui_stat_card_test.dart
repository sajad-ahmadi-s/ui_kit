import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(
      const UiStatCard(label: 'Sales today', value: '\$8,500'),
      isA<StatelessWidget>(),
    );
  });

  testWidgets('renders label, value, delta, and icon', (tester) async {
    await _pumpDataDisplay(
      tester,
      const UiStatCard(
        label: 'SALES TODAY',
        value: '\$8,500',
        delta: '12% vs last week',
        icon: UiIconKind.sparkle,
      ),
    );

    expect(find.text('SALES TODAY'), findsOneWidget);
    expect(_richTextFinder('\$8,500'), findsOneWidget);
    expect(find.text('12%'), findsOneWidget);
    expect(find.text('vs last week'), findsOneWidget);
    expect(_iconFinder(UiIconKind.sparkle), findsOneWidget);
    expect(_iconFinder(UiIconKind.up), findsOneWidget);
  });

  testWidgets('renders down arrow for negative delta', (tester) async {
    await _pumpDataDisplay(
      tester,
      const UiStatCard(
        label: 'SALES TODAY',
        value: '\$8,500',
        delta: '4% down',
        deltaUp: false,
      ),
    );

    expect(_iconFinder(UiIconKind.down), findsOneWidget);
  });

  testWidgets('value uses regular weight and delta suffix is muted', (
    tester,
  ) async {
    await _pumpDataDisplay(
      tester,
      const UiStatCard(
        label: 'SALES TODAY',
        value: '\$8,500',
        delta: '12% vs last week',
      ),
    );

    final valueText = _findTextSpan('\$8,500', tester);
    final leadingDeltaText = tester.widget<Text>(find.text('12%'));
    final trailingDeltaText = tester.widget<Text>(find.text('vs last week'));

    expect(valueText.style?.fontWeight, FontWeight.w400);
    expect(leadingDeltaText.style?.color, _theme.colors.success);
    expect(trailingDeltaText.style?.color, _theme.colors.ink3);
  });
}

Finder _iconFinder(UiIconKind kind) {
  return find.byWidgetPredicate(
    (widget) => widget is UiIcon && widget.kind == kind,
  );
}

Finder _richTextFinder(String text) {
  return find.byWidgetPredicate(
    (widget) => widget is RichText && widget.text.toPlainText().contains(text),
  );
}

TextSpan _findTextSpan(String text, WidgetTester tester) {
  final richText = tester.widget<RichText>(_richTextFinder(text));
  final rootSpan = richText.text as TextSpan;
  final spans = rootSpan.children ?? const <InlineSpan>[];

  for (final span in spans) {
    if (span is TextSpan && span.text == text) {
      return span;
    }
  }

  throw StateError('Missing TextSpan for "$text".');
}

Future<void> _pumpDataDisplay(WidgetTester tester, Widget child) async {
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
