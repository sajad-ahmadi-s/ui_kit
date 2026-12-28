import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('UiBottomSheet is stateless', () {
    expect(const UiBottomSheet(child: Text('Body')), isA<StatelessWidget>());
  });

  testWidgets('renders child, header slots, footer, and default handle', (
    tester,
  ) async {
    await _pumpBottomSheet(
      tester,
      const UiBottomSheet(
        title: 'Project details',
        subtitle: 'Ready for review',
        leading: Text('L'),
        trailing: Text('T'),
        footer: Text('Footer slot'),
        child: Text('Sheet body'),
      ),
    );

    final decoration = _panelDecoration(tester);

    expect(find.text('Project details'), findsOneWidget);
    expect(find.text('Ready for review'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (widget) => widget is UiText && widget.text == 'Ready for review',
      ),
      findsOneWidget,
    );
    expect(find.text('L'), findsOneWidget);
    expect(find.text('T'), findsOneWidget);
    expect(find.text('Footer slot'), findsOneWidget);
    expect(find.text('Sheet body'), findsOneWidget);
    expect(_handleFinder(), findsOneWidget);
    expect(decoration.boxShadow, _theme.elevation.shadow3);
  });

  testWidgets('can hide handle', (tester) async {
    await _pumpBottomSheet(
      tester,
      const UiBottomSheet(showHandle: false, child: Text('Sheet body')),
    );

    expect(find.text('Sheet body'), findsOneWidget);
    expect(_handleFinder(), findsNothing);
  });

  testWidgets(
    'renders close button only when enabled and onClose is provided',
    (tester) async {
      await _pumpBottomSheet(
        tester,
        const UiBottomSheet(title: 'Details', child: Text('Sheet body')),
      );

      expect(_iconFinder(UiIconKind.x), findsNothing);

      var closeCount = 0;

      await _pumpBottomSheet(
        tester,
        UiBottomSheet(
          title: 'Details',
          onClose: () {
            closeCount += 1;
          },
          child: const Text('Sheet body'),
        ),
      );

      await tester.tap(find.bySemanticsLabel('Close sheet'));

      expect(_iconFinder(UiIconKind.x), findsOneWidget);
      expect(find.byType(UiIconButton), findsOneWidget);
      expect(closeCount, 1);

      await _pumpBottomSheet(
        tester,
        UiBottomSheet(
          title: 'Details',
          showCloseButton: false,
          onClose: () {
            closeCount += 1;
          },
          child: const Text('Sheet body'),
        ),
      );

      expect(_iconFinder(UiIconKind.x), findsNothing);
    },
  );

  testWidgets('does not require navigation context', (tester) async {
    var closeCount = 0;

    await _pumpBottomSheet(
      tester,
      UiBottomSheet(
        title: 'Details',
        onClose: () {
          closeCount += 1;
        },
        child: const Text('Sheet body'),
      ),
    );

    expect(
      tester.getCenter(find.bySemanticsLabel('Close sheet')).dx,
      greaterThan(tester.getCenter(find.text('Details')).dx),
    );
    await tester.tap(find.bySemanticsLabel('Close sheet'));

    expect(closeCount, 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('handles long title and subtitle in narrow layouts', (
    tester,
  ) async {
    await _pumpBottomSheet(
      tester,
      const UiBottomSheet(
        title:
            'Very long title that should stay within the header without '
            'throwing a layout exception',
        subtitle:
            'Very long subtitle that should wrap or ellipsize without '
            'breaking a compact mobile width.',
        child: Text('Sheet body'),
      ),
      width: 240,
    );

    expect(find.textContaining('Very long title'), findsOneWidget);
    expect(find.textContaining('Very long subtitle'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('applies max height factor in constrained viewports', (
    tester,
  ) async {
    await _pumpBottomSheet(
      tester,
      const UiBottomSheet(
        maxHeightFactor: 0.5,
        child: SizedBox(height: 1000, child: Text('Tall body')),
      ),
      height: 400,
    );

    final panelRect = tester.getRect(_panelFinder());

    expect(panelRect.height, lessThanOrEqualTo(200));
    expect(find.text('Tall body'), findsOneWidget);
  });

  testWidgets('example default composition fits its preview height', (
    tester,
  ) async {
    await _pumpBottomSheet(
      tester,
      UiBottomSheet(
        title: 'Sheet title',
        subtitle: 'Visual shell only; the host owns presentation.',
        leading: const UiIcon(kind: UiIconKind.calendar, size: 18),
        maxHeightFactor: 1,
        footer: Align(
          alignment: Alignment.centerRight,
          child: UiAction.primary(label: 'Done', onPressed: () {}),
        ),
        child: const SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              UiListItem(
                title: 'Review content',
                subtitle: 'Any app-owned child can render here.',
                icon: UiIconKind.doc,
              ),
              SizedBox(height: 12),
              UiListItem(
                title: 'Footer slot',
                subtitle: 'Actions stay caller-defined.',
                icon: UiIconKind.checkCircle,
              ),
            ],
          ),
        ),
      ),
      height: 300,
    );

    expect(find.text('Sheet title'), findsOneWidget);
    expect(find.text('Done'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}

Finder _handleFinder() {
  return find.byWidgetPredicate(
    (widget) => widget is SizedBox && widget.width == 36 && widget.height == 4,
  );
}

Finder _panelFinder() {
  return find.byWidgetPredicate((widget) {
    if (widget is! DecoratedBox || widget.decoration is! BoxDecoration) {
      return false;
    }

    final decoration = widget.decoration as BoxDecoration;
    return decoration.color == _theme.colors.cream1 &&
        decoration.boxShadow == _theme.elevation.shadow3;
  });
}

BoxDecoration _panelDecoration(WidgetTester tester) {
  final decoratedBox = tester.widget<DecoratedBox>(_panelFinder());
  return decoratedBox.decoration as BoxDecoration;
}

Finder _iconFinder(UiIconKind kind) {
  return find.byWidgetPredicate(
    (widget) => widget is UiIcon && widget.kind == kind,
  );
}

Future<void> _pumpBottomSheet(
  WidgetTester tester,
  Widget child, {
  double width = 360,
  double height = 520,
}) async {
  await tester.pumpWidget(
    UiTheme(
      data: _theme,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Center(
          child: SizedBox(width: width, height: height, child: child),
        ),
      ),
    ),
  );
}
