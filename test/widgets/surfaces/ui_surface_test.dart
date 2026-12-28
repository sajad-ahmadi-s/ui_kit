import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('surface widgets are stateless', () {
    expect(const UiSurface(child: SizedBox.shrink()), isA<StatelessWidget>());
    expect(
      const UiContentSurface(child: SizedBox.shrink()),
      isA<StatelessWidget>(),
    );
    expect(
      const UiValueSurface(label: 'Projects', value: '128'),
      isA<StatelessWidget>(),
    );
    expect(
      const UiSurfaceRow(leading: SizedBox.shrink(), title: 'Inbox'),
      isA<StatelessWidget>(),
    );
  });

  testWidgets('UiSurface renders child', (tester) async {
    await _pumpUiSurface(tester, const UiSurface(child: Text('Surface child')));

    expect(find.text('Surface child'), findsOneWidget);
  });

  testWidgets('UiSurface uses theme surface styling', (tester) async {
    await _pumpUiSurface(tester, const UiSurface(child: SizedBox.shrink()));

    final decoration = _surfaceDecoration(tester);
    final border = decoration.border as Border?;

    expect(decoration.color, _theme.colors.cream1);
    expect(border?.top.color, _theme.colors.cream2);
    expect(decoration.borderRadius, BorderRadius.circular(_theme.radius.xl));
    expect(decoration.boxShadow, _theme.elevation.shadow2);
  });

  testWidgets('UiSurface respects custom padding', (tester) async {
    const padding = EdgeInsets.symmetric(vertical: 7, horizontal: 11);

    await _pumpUiSurface(
      tester,
      const UiSurface(padding: padding, child: Text('Padded')),
    );

    final paddingWidget = tester.widget<Padding>(find.byType(Padding));

    expect(paddingWidget.padding, padding);
  });

  testWidgets('UiContentSurface renders title, subtitle, and child', (
    tester,
  ) async {
    await _pumpUiSurface(
      tester,
      const UiContentSurface(
        title: 'Overview',
        subtitle: 'Today',
        child: Text('Content body'),
      ),
    );

    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Content body'), findsOneWidget);
  });

  testWidgets('UiValueSurface renders label, value, and optional description', (
    tester,
  ) async {
    await _pumpUiSurface(
      tester,
      const UiValueSurface(
        label: 'Projects',
        value: '128',
        description: 'Booked today',
      ),
    );

    expect(find.text('Projects'), findsOneWidget);
    expect(find.text('128'), findsOneWidget);
    expect(find.text('Booked today'), findsOneWidget);
  });

  testWidgets('UiValueSurface omits missing description', (tester) async {
    await _pumpUiSurface(
      tester,
      const UiValueSurface(label: 'Projects', value: '128'),
    );

    expect(find.text('Projects'), findsOneWidget);
    expect(find.text('128'), findsOneWidget);
    expect(find.text('Booked today'), findsNothing);
  });

  testWidgets('UiSurfaceRow renders leading, title, subtitle, and trailing', (
    tester,
  ) async {
    await _pumpUiSurface(
      tester,
      const UiSurfaceRow(
        leading: Text('Leading'),
        title: 'Inbox',
        subtitle: '12 updates',
        trailing: Text('Trailing'),
      ),
    );

    expect(find.text('Leading'), findsOneWidget);
    expect(find.text('Inbox'), findsOneWidget);
    expect(find.text('12 updates'), findsOneWidget);
    expect(find.text('Trailing'), findsOneWidget);
  });

  testWidgets('UiSurfaceRow uses row surface styling', (tester) async {
    await _pumpUiSurface(
      tester,
      const UiSurfaceRow(leading: Text('Leading'), title: 'Inbox'),
    );

    final decoration = _surfaceDecoration(tester);

    expect(decoration.borderRadius, BorderRadius.circular(_theme.radius.md));
    expect(decoration.boxShadow, isNull);
  });
}

BoxDecoration _surfaceDecoration(WidgetTester tester) {
  final decoratedBox = tester.widget<DecoratedBox>(find.byType(DecoratedBox));
  return decoratedBox.decoration as BoxDecoration;
}

Future<void> _pumpUiSurface(WidgetTester tester, Widget child) async {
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
