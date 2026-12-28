import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(const UiListItem(title: 'Project'), isA<StatelessWidget>());
  });

  testWidgets('renders list item slots', (tester) async {
    await _pumpListItem(
      tester,
      const UiListItem(
        leading: Text('Leading'),
        title: 'Marcus Bell',
        subtitle: '9:00 AM · Mia Chen',
        trailing: Text('Trailing'),
      ),
    );

    expect(find.text('Leading'), findsOneWidget);
    expect(find.text('Marcus Bell'), findsOneWidget);
    expect(find.text('9:00 AM · Mia Chen'), findsOneWidget);
    expect(find.text('Trailing'), findsOneWidget);
  });

  testWidgets('renders package leading icon tile', (tester) async {
    await _pumpListItem(
      tester,
      const UiListItem(
        icon: UiIconKind.team,
        title: 'Marcus Bell',
        subtitle: '9:00 AM · Mia Chen',
      ),
    );

    final icon = tester.widget<UiIcon>(
      find.byWidgetPredicate(
        (widget) => widget is UiIcon && widget.kind == UiIconKind.team,
      ),
    );
    final tileDecoration = _decorationWithColor(tester, _theme.colors.sage3);

    expect(find.text('Marcus Bell'), findsOneWidget);
    expect(icon.size, 17);
    expect(icon.stroke, 1.7);
    expect(icon.color, _theme.colors.ai3);
    expect(tileDecoration.borderRadius, BorderRadius.circular(9));
  });
}

Future<void> _pumpListItem(WidgetTester tester, Widget child) async {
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

BoxDecoration _decorationWithColor(WidgetTester tester, Color color) {
  final decoratedBox = tester.widget<DecoratedBox>(
    find
        .byWidgetPredicate(
          (widget) =>
              widget is DecoratedBox &&
              widget.decoration is BoxDecoration &&
              (widget.decoration as BoxDecoration).color == color,
        )
        .first,
  );

  return decoratedBox.decoration as BoxDecoration;
}
