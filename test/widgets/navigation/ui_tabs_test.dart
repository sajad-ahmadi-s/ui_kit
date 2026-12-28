import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();
const _tabs = <UiTabItem>[
  UiTabItem(value: 'overview', label: 'Overview'),
  UiTabItem(value: 'today', label: 'Today', count: '22'),
  UiTabItem(value: 'flagged', label: 'Flagged', count: '2'),
];

void main() {
  test('UiTabs is stateless', () {
    expect(UiTabs(tabs: _tabs, value: 'overview'), isA<StatelessWidget>());
  });

  testWidgets('UiTabs renders labels, counts, and selected indicator', (
    tester,
  ) async {
    await _pumpUiTabs(tester, UiTabs(tabs: _tabs, value: 'overview'));

    expect(find.text('Overview'), findsOneWidget);
    expect(find.text('Today'), findsOneWidget);
    expect(find.text('Flagged'), findsOneWidget);
    expect(find.text('22'), findsOneWidget);
    expect(find.text('2'), findsOneWidget);
    expect(_selectedIndicatorFinder(), findsOneWidget);
  });

  testWidgets('UiTabs callback fires on tab change', (tester) async {
    String? nextValue;

    await _pumpUiTabs(
      tester,
      UiTabs(
        tabs: _tabs,
        value: 'overview',
        onChanged: (value) {
          nextValue = value;
        },
      ),
    );

    await tester.tap(find.text('Today'));

    expect(nextValue, 'today');
  });

  testWidgets('UiTabs does not fire when onChanged is null', (tester) async {
    await _pumpUiTabs(tester, UiTabs(tabs: _tabs, value: 'overview'));

    await tester.tap(find.text('Today'));

    expect(_selectedIndicatorFinder(), findsOneWidget);
  });

  testWidgets('UiTabs does not fire for disabled tab item', (tester) async {
    var callCount = 0;

    await _pumpUiTabs(
      tester,
      UiTabs(
        tabs: const <UiTabItem>[
          UiTabItem(value: 'overview', label: 'Overview'),
          UiTabItem(value: 'today', label: 'Today', enabled: false),
        ],
        value: 'overview',
        onChanged: (_) {
          callCount += 1;
        },
      ),
    );

    await tester.tap(find.text('Today'));

    expect(callCount, 0);
  });
}

Finder _selectedIndicatorFinder() {
  return find.byWidgetPredicate((widget) {
    if (widget is! DecoratedBox || widget.decoration is! BoxDecoration) {
      return false;
    }

    final decoration = widget.decoration as BoxDecoration;
    final border = decoration.border;

    if (border is! Border) {
      return false;
    }

    return border.bottom.width == 2 &&
        border.bottom.color == _theme.colors.sage0;
  });
}

Future<void> _pumpUiTabs(WidgetTester tester, Widget child) async {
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
