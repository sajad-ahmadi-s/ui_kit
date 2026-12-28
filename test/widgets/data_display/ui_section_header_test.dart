import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('UiSectionHeader is stateless', () {
    expect(const UiSectionHeader(title: 'Upcoming'), isA<StatelessWidget>());
  });

  testWidgets('renders title', (tester) async {
    await _pumpSectionHeader(
      tester,
      const UiSectionHeader(title: 'Upcoming'),
    );

    expect(find.text('Upcoming'), findsOneWidget);
  });

  testWidgets('renders subtitle when provided', (tester) async {
    await _pumpSectionHeader(
      tester,
      const UiSectionHeader(title: 'Upcoming', subtitle: 'Ready for review'),
    );

    expect(find.text('Upcoming'), findsOneWidget);
    expect(find.text('Ready for review'), findsOneWidget);
  });

  testWidgets('renders leading and trailing slots', (tester) async {
    await _pumpSectionHeader(
      tester,
      const UiSectionHeader(
        title: 'Upcoming',
        leading: Text('Leading'),
        trailing: Text('Trailing'),
      ),
    );

    expect(find.text('Leading'), findsOneWidget);
    expect(find.text('Trailing'), findsOneWidget);
  });

  testWidgets('supports dense mode', (tester) async {
    await _pumpSectionHeader(
      tester,
      const UiSectionHeader(title: 'Upcoming'),
    );

    final defaultHeight = tester.getSize(find.byType(UiSectionHeader)).height;

    await _pumpSectionHeader(
      tester,
      const UiSectionHeader(title: 'Upcoming', dense: true),
    );

    final denseHeight = tester.getSize(find.byType(UiSectionHeader)).height;

    expect(denseHeight, lessThan(defaultHeight));
  });

  testWidgets('handles long title and subtitle without layout exception', (
    tester,
  ) async {
    await _pumpSectionHeader(
      tester,
      const SizedBox(
        width: 180,
        child: UiSectionHeader(
          title:
              'Very long section header title that should ellipsize in a '
              'narrow layout',
          subtitle:
              'Very long section header subtitle that should not overflow '
              'the available row width.',
        ),
      ),
    );

    expect(
      find.textContaining('Very long section header title'),
      findsOneWidget,
    );
    expect(
      find.textContaining('Very long section header subtitle'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('does not include expand or collapse behavior', (tester) async {
    await _pumpSectionHeader(
      tester,
      const UiSectionHeader(title: 'Upcoming'),
    );

    expect(find.byType(GestureDetector), findsNothing);
    expect(_iconFinder(UiIconKind.up), findsNothing);
    expect(_iconFinder(UiIconKind.down), findsNothing);
  });
}

Finder _iconFinder(UiIconKind kind) {
  return find.byWidgetPredicate(
    (widget) => widget is UiIcon && widget.kind == kind,
  );
}

Future<void> _pumpSectionHeader(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    UiTheme(
      data: _theme,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: SizedBox(width: 320, child: child)),
      ),
    ),
  );
}
