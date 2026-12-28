import 'package:ui_kit/ui_kit.dart';
import 'package:material_ui/material_ui.dart'
    show Material, MaterialApp, TextField;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  for (final variant in [
    UiSearchFieldVariant.rounded,
    UiSearchFieldVariant.centered,
  ]) {
    testWidgets('$variant clears the controller and notifies once', (
      tester,
    ) async {
      final controller = TextEditingController();
      addTearDown(controller.dispose);
      final changes = <String>[];
      var clears = 0;
      await _pumpSearchField(
        tester,
        UiSearchField(
          variant: variant,
          controller: controller,
          onChanged: changes.add,
          onClear: () => clears++,
        ),
      );
      if (variant == UiSearchFieldVariant.centered) {
        expect(tester.getSize(find.byType(UiSearchField)).height, 40);
        expect(
          tester.getCenter(find.text('Search')).dy,
          tester.getCenter(find.byType(UiSearchField)).dy,
        );
      }
      await tester.enterText(find.byType(TextField), 'Ada');
      await tester.pump();
      await tester.tap(_iconFinder(UiIconKind.x));
      await tester.pump();
      expect(controller.text, isEmpty);
      expect(changes, ['Ada', '']);
      expect(clears, 1);
      expect(_iconFinder(UiIconKind.x), findsNothing);
    });
  }

  test('UiSearchField is stateful', () {
    expect(const UiSearchField(), isA<StatefulWidget>());
  });

  testWidgets('renders default placeholder and search icon', (tester) async {
    await _pumpSearchField(tester, const UiSearchField());

    final textField = _textField(tester);
    final icon = _icon(UiIconKind.search, tester);

    expect(textField.decoration?.hintText, 'Search');
    expect(icon.size, 16);
  });

  testWidgets('accepts typed input and calls onChanged', (tester) async {
    var value = '';

    await _pumpSearchField(
      tester,
      UiSearchField(
        onChanged: (nextValue) {
          value = nextValue;
        },
      ),
    );

    await tester.enterText(find.byType(UiSearchField), 'Ada');

    expect(value, 'Ada');
    expect(_textField(tester).controller?.text, 'Ada');
  });

  testWidgets('calls onSubmitted', (tester) async {
    var submittedValue = '';

    await _pumpSearchField(
      tester,
      UiSearchField(
        onSubmitted: (nextValue) {
          submittedValue = nextValue;
        },
      ),
    );

    await tester.enterText(find.byType(UiSearchField), 'Ada');
    await tester.testTextInput.receiveAction(TextInputAction.search);
    await tester.pump();

    expect(submittedValue, 'Ada');
  });

  testWidgets('shows clear affordance when text exists', (tester) async {
    await _pumpSearchField(tester, const UiSearchField());

    expect(find.bySemanticsLabel('Clear search'), findsNothing);

    await tester.enterText(find.byType(UiSearchField), 'Ada');
    await tester.pump();

    expect(find.bySemanticsLabel('Clear search'), findsOneWidget);
    expect(_iconFinder(UiIconKind.x), findsOneWidget);
  });

  testWidgets('clear affordance clears text and calls callbacks', (
    tester,
  ) async {
    final changedValues = <String>[];
    var clearCount = 0;

    await _pumpSearchField(
      tester,
      UiSearchField(
        onChanged: changedValues.add,
        onClear: () {
          clearCount += 1;
        },
      ),
    );

    await tester.enterText(find.byType(UiSearchField), 'Ada');
    await tester.pump();
    await tester.tap(find.bySemanticsLabel('Clear search'));
    await tester.pump();

    expect(_textField(tester).controller?.text, '');
    expect(changedValues, <String>['Ada', '']);
    expect(clearCount, 1);
    expect(find.bySemanticsLabel('Clear search'), findsNothing);
  });

  testWidgets('works with external controller', (tester) async {
    final controller = TextEditingController(text: 'Priya');
    addTearDown(controller.dispose);

    await _pumpSearchField(tester, UiSearchField(controller: controller));

    expect(_textField(tester).controller, controller);
    expect(find.bySemanticsLabel('Clear search'), findsOneWidget);

    controller.text = 'Mina';
    await tester.pump();

    expect(_textField(tester).controller?.text, 'Mina');
  });

  testWidgets('clear affordance clears external controller', (tester) async {
    final controller = TextEditingController(text: 'Priya');
    addTearDown(controller.dispose);
    final changedValues = <String>[];
    var clearCount = 0;

    await _pumpSearchField(
      tester,
      UiSearchField(
        controller: controller,
        onChanged: changedValues.add,
        onClear: () {
          clearCount += 1;
        },
      ),
    );

    await tester.tap(find.bySemanticsLabel('Clear search'));
    await tester.pump();

    expect(controller.text, '');
    expect(changedValues, <String>['']);
    expect(clearCount, 1);
  });

  testWidgets('works without external controller', (tester) async {
    await _pumpSearchField(tester, const UiSearchField());

    await tester.enterText(find.byType(UiSearchField), 'Noah');

    expect(_textField(tester).controller?.text, 'Noah');
    expect(tester.takeException(), isNull);
  });

  testWidgets('disabled state prevents editing and clear affordance', (
    tester,
  ) async {
    final controller = TextEditingController(text: 'Ada');
    addTearDown(controller.dispose);
    var value = '';

    await _pumpSearchField(
      tester,
      UiSearchField(
        controller: controller,
        enabled: false,
        onChanged: (nextValue) {
          value = nextValue;
        },
      ),
    );

    await tester.enterText(find.byType(UiSearchField), 'Mina');

    expect(_textField(tester).enabled, isFalse);
    expect(controller.text, 'Ada');
    expect(value, '');
    expect(find.bySemanticsLabel('Clear search'), findsNothing);
  });

  testWidgets('supports custom leading and trailing widgets', (tester) async {
    await _pumpSearchField(
      tester,
      const UiSearchField(leading: Text('Leading'), trailing: Text('Trailing')),
    );

    expect(find.text('Leading'), findsOneWidget);
    expect(find.text('Trailing'), findsOneWidget);
    expect(_iconFinder(UiIconKind.search), findsNothing);
  });
}

TextField _textField(WidgetTester tester) {
  return tester.widget<TextField>(find.byType(TextField));
}

UiIcon _icon(UiIconKind kind, WidgetTester tester) {
  return tester.widget<UiIcon>(_iconFinder(kind));
}

Finder _iconFinder(UiIconKind kind) {
  return find.byWidgetPredicate(
    (widget) => widget is UiIcon && widget.kind == kind,
  );
}

Future<void> _pumpSearchField(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Material(
        child: UiTheme(
          data: _theme,
          child: Center(child: SizedBox(width: 320, child: child)),
        ),
      ),
    ),
  );
}
