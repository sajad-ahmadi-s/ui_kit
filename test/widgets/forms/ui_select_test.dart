import 'package:ui_kit/ui_kit.dart';
import 'package:material_ui/material_ui.dart' show Material, MaterialApp;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(
      const UiSelect(value: 'a', options: <UiSelectOption>[]),
      isA<StatelessWidget>(),
    );
  });

  testWidgets('renders current value and emits changed option', (tester) async {
    String? selected;

    await _pumpSelect(
      tester,
      UiSelect(
        label: 'Owner',
        value: 'sam_rivera',
        options: const <UiSelectOption>[
          UiSelectOption(value: 'sam_rivera', label: 'Sam Rivera'),
          UiSelectOption(value: 'mia_chen', label: 'Mia Chen'),
        ],
        onChanged: (value) {
          selected = value;
        },
      ),
    );

    expect(find.text('Sam Rivera'), findsOneWidget);

    await tester.tap(find.byType(UiSelectEntry));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Mia Chen').last);
    await tester.pumpAndSettle();

    expect(selected, 'mia_chen');
  });

  testWidgets('disabled select does not open menu or emit changes', (
    tester,
  ) async {
    var changed = false;

    await _pumpSelect(
      tester,
      UiSelect(
        value: 'sam_rivera',
        enabled: false,
        options: const <UiSelectOption>[
          UiSelectOption(value: 'sam_rivera', label: 'Sam Rivera'),
          UiSelectOption(value: 'mia_chen', label: 'Mia Chen'),
        ],
        onChanged: (_) {
          changed = true;
        },
      ),
    );

    await tester.tap(find.byType(UiSelectEntry));
    await tester.pumpAndSettle();

    expect(find.text('Mia Chen'), findsNothing);
    expect(changed, isFalse);
  });
}

Future<void> _pumpSelect(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Material(
        child: UiTheme(
          data: _theme,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Center(child: SizedBox(width: 320, child: child)),
          ),
        ),
      ),
    ),
  );
}
