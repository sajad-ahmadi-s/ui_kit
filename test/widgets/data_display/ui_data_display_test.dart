import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('data display widgets are stateless', () {
    expect(const UiDataRow(title: 'Project'), isA<StatelessWidget>());
    expect(
      const UiKeyValue(label: 'Status', value: 'Ready'),
      isA<StatelessWidget>(),
    );
    expect(
      const UiKeyValueList(
        rows: <UiKeyValueRow>[UiKeyValueRow(label: 'Status', value: 'Ready')],
      ),
      isA<StatelessWidget>(),
    );
    expect(
      const UiTable(
        columnLabels: <String>['Name'],
        rows: <List<Widget>>[
          <Widget>[Text('Mina')],
        ],
      ),
      isA<StatelessWidget>(),
    );
    expect(
      const UiPagination(currentPage: 1, totalPages: 3),
      isA<StatelessWidget>(),
    );
  });

  testWidgets('UiDataRow renders leading, title, subtitle, and trailing', (
    tester,
  ) async {
    await _pumpUiDataDisplay(
      tester,
      const UiDataRow(
        leading: Text('Leading'),
        title: 'Project setup',
        subtitle: 'Ready for review',
        trailing: Text('Trailing'),
      ),
    );

    expect(find.text('Leading'), findsOneWidget);
    expect(find.text('Project setup'), findsOneWidget);
    expect(find.text('Ready for review'), findsOneWidget);
    expect(find.text('Trailing'), findsOneWidget);
  });

  testWidgets('UiKeyValue renders label, value, and description', (
    tester,
  ) async {
    await _pumpUiDataDisplay(
      tester,
      const UiKeyValue(
        label: 'Last sync',
        value: '12:45 PM',
        description: 'Updated by caller',
      ),
    );

    expect(find.text('Last sync'), findsOneWidget);
    expect(find.text('12:45 PM'), findsOneWidget);
    expect(find.text('Updated by caller'), findsOneWidget);
  });

  testWidgets('UiKeyValue does not paint a background container', (
    tester,
  ) async {
    await _pumpUiDataDisplay(
      tester,
      const UiKeyValue(label: 'Last sync', value: '12:45 PM'),
    );

    expect(_surfaceDecorationFinder(), findsNothing);
  });

  testWidgets('UiKeyValueList renders rows', (tester) async {
    await _pumpUiDataDisplay(
      tester,
      const UiKeyValueList(
        rows: <UiKeyValueRow>[
          UiKeyValueRow(label: 'Project', value: 'Website refresh'),
          UiKeyValueRow(label: 'Budget', value: '\$975', mono: true),
        ],
      ),
    );

    expect(find.text('Project'), findsOneWidget);
    expect(find.text('Website refresh'), findsOneWidget);
    expect(find.text('Budget'), findsOneWidget);
    expect(find.text('\$975'), findsOneWidget);
  });

  testWidgets('UiKeyValueList keeps values aligned to trailing edge', (
    tester,
  ) async {
    await _pumpUiDataDisplay(
      tester,
      const SizedBox(
        width: 420,
        child: UiKeyValueList(
          rows: <UiKeyValueRow>[
            UiKeyValueRow(label: 'Project', value: 'Website refresh'),
            UiKeyValueRow(label: 'Budget', value: '\$975'),
          ],
        ),
      ),
    );

    final firstValueRect = tester.getRect(find.text('Website refresh'));
    final secondValueRect = tester.getRect(find.text('\$975'));

    expect(
      (firstValueRect.right - secondValueRect.right).abs(),
      lessThanOrEqualTo(1),
    );
  });

  testWidgets('UiKeyValueList does not paint a background container', (
    tester,
  ) async {
    await _pumpUiDataDisplay(
      tester,
      const UiKeyValueList(
        rows: <UiKeyValueRow>[
          UiKeyValueRow(label: 'Project', value: 'Website refresh'),
          UiKeyValueRow(label: 'Budget', value: '\$975'),
        ],
      ),
    );

    expect(_surfaceDecorationFinder(), findsNothing);
  });

  testWidgets('UiTable renders headers and rows', (tester) async {
    await _pumpUiDataDisplay(
      tester,
      const UiTable(
        columnLabels: <String>['Name', 'Status'],
        rows: <List<Widget>>[
          <Widget>[Text('Ava Stone'), Text('Active')],
          <Widget>[Text('Noah Reed'), Text('Waiting')],
        ],
      ),
    );

    expect(find.text('Name'), findsOneWidget);
    expect(find.text('Status'), findsOneWidget);
    expect(find.text('Ava Stone'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
    expect(find.text('Noah Reed'), findsOneWidget);
    expect(find.text('Waiting'), findsOneWidget);
  });

  testWidgets('UiTable supports widget cells', (tester) async {
    const statusKey = Key('status-cell');

    await _pumpUiDataDisplay(
      tester,
      const UiTable(
        columnLabels: <String>['Item', 'Status'],
        rows: <List<Widget>>[
          <Widget>[
            Text('Campaign'),
            UiStatusLabel(
              key: statusKey,
              label: 'Live',
              tone: UiStatusLabelTone.success,
              showDot: true,
            ),
          ],
        ],
      ),
    );

    expect(find.text('Campaign'), findsOneWidget);
    expect(find.byKey(statusKey), findsOneWidget);
    expect(find.text('Live'), findsOneWidget);

    final pillRect = tester.getRect(
      find.byWidgetPredicate(
        (widget) =>
            widget is DecoratedBox &&
            widget.decoration is BoxDecoration &&
            (widget.decoration as BoxDecoration).color ==
                _theme.colors.successTint,
      ),
    );
    final tableRect = tester.getRect(find.byType(UiTable));

    expect(pillRect.width, lessThan(tableRect.width / 2));
  });

  testWidgets('UiPagination renders selected page', (tester) async {
    await _pumpUiDataDisplay(
      tester,
      const UiPagination(currentPage: 2, totalPages: 4),
    );

    final selectedDecoration = tester.widget<DecoratedBox>(
      find
          .ancestor(of: find.text('2'), matching: find.byType(DecoratedBox))
          .first,
    );
    final boxDecoration = selectedDecoration.decoration as BoxDecoration;

    expect(boxDecoration.color, _theme.colors.sage0);
  });

  testWidgets('UiPagination page button callback fires', (tester) async {
    var selectedPage = 0;

    await _pumpUiDataDisplay(
      tester,
      UiPagination(
        currentPage: 2,
        totalPages: 4,
        onPageChanged: (page) {
          selectedPage = page;
        },
      ),
    );

    await tester.tap(find.text('3'));

    expect(selectedPage, 3);
  });

  testWidgets('UiPagination previous is disabled at page 1', (tester) async {
    var selectedPage = 0;

    await _pumpUiDataDisplay(
      tester,
      UiPagination(
        currentPage: 1,
        totalPages: 4,
        onPageChanged: (page) {
          selectedPage = page;
        },
      ),
    );

    await tester.tap(find.bySemanticsLabel('Previous page'));
    expect(selectedPage, 0);

    final opacity = tester.widget<Opacity>(
      find.descendant(
        of: find.bySemanticsLabel('Previous page'),
        matching: find.byType(Opacity),
      ),
    );
    expect(opacity.opacity, 0.4);
  });

  testWidgets('UiPagination next is disabled at last page', (tester) async {
    var selectedPage = 0;

    await _pumpUiDataDisplay(
      tester,
      UiPagination(
        currentPage: 4,
        totalPages: 4,
        onPageChanged: (page) {
          selectedPage = page;
        },
      ),
    );

    await tester.tap(find.bySemanticsLabel('Next page'));
    expect(selectedPage, 0);

    final opacity = tester.widget<Opacity>(
      find.descendant(
        of: find.bySemanticsLabel('Next page'),
        matching: find.byType(Opacity),
      ),
    );
    expect(opacity.opacity, 0.4);
  });
}

Finder _surfaceDecorationFinder() {
  return find.byWidgetPredicate((widget) {
    if (widget is! DecoratedBox || widget.decoration is! BoxDecoration) {
      return false;
    }

    final decoration = widget.decoration as BoxDecoration;
    final border = decoration.border;

    return decoration.color == _theme.colors.cream1 && border is Border;
  });
}

Future<void> _pumpUiDataDisplay(WidgetTester tester, Widget child) async {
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
