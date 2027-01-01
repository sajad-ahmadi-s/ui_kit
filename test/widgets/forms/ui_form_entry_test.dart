import 'package:ui_kit/ui_kit.dart';
import 'package:material_ui/material_ui.dart'
    show
        InputDecoration,
        Material,
        MaterialApp,
        OutlineInputBorder,
        TextField,
        TextFormField;
import 'package:flutter/widgets.dart';


import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('form entry widgets are stateless', () {
    expect(const UiTextEntry(), isA<StatelessWidget>());
    expect(const UiTextArea(), isA<StatelessWidget>());
    expect(const UiSelectEntry(value: 'Open'), isA<StatelessWidget>());
  });

  testWidgets('text entry renders label, placeholder, hint, and error', (
    tester,
  ) async {
    await _pumpUiForm(
      tester,
      const UiTextEntry(
        label: 'Email',
        placeholder: 'you@example.com',
        initialValue: 'ada@example.com',
        hint: 'Use your work email',
      ),
    );

    expect(find.text('EMAIL'), findsOneWidget);
    expect(_textEntryDecoration(tester).hintText, 'you@example.com');
    expect(_textField(tester).controller?.text, 'ada@example.com');
    expect(find.text('Use your work email'), findsOneWidget);

    await _pumpUiForm(
      tester,
      const UiTextEntry(
        label: 'Email',
        placeholder: 'you@example.com',
        error: 'Email is required',
      ),
    );

    final enabledBorder =
        _textEntryDecoration(tester).enabledBorder as OutlineInputBorder?;

    expect(find.text('EMAIL'), findsOneWidget);
    expect(find.text('Email is required'), findsOneWidget);
    expect(enabledBorder?.borderSide.color, _theme.colors.terracotta);
  });

  testWidgets('text entry exposes its label on the editable field', (
    tester,
  ) async {
    final handle = tester.ensureSemantics();
    for (final label in ['Email', 'ایمیل']) {
      await _pumpUiForm(tester, UiTextEntry(label: label));
      final node = tester.getSemantics(find.byType(TextField));
      expect(node.label, label);
      expect(node.flagsCollection.isTextField, isTrue);
    }
    handle.dispose();
  });

  testWidgets('text entry calls onChanged', (tester) async {
    var value = '';

    await _pumpUiForm(
      tester,
      UiTextEntry(
        onChanged: (nextValue) {
          value = nextValue;
        },
      ),
    );

    await tester.enterText(find.byType(TextFormField), 'Ada');

    expect(value, 'Ada');
  });

  testWidgets('text entry supports obscure text', (tester) async {
    await _pumpUiForm(tester, const UiTextEntry(obscureText: true));

    expect(_textField(tester).obscureText, isTrue);
  });

  testWidgets('text entry calls onSubmitted', (tester) async {
    var submittedValue = '';

    await _pumpUiForm(
      tester,
      UiTextEntry(
        textInputAction: TextInputAction.done,
        onSubmitted: (nextValue) {
          submittedValue = nextValue;
        },
      ),
    );

    await tester.enterText(find.byType(TextFormField), 'Ada');
    await tester.testTextInput.receiveAction(TextInputAction.done);
    await tester.pump();

    expect(submittedValue, 'Ada');
  });

  testWidgets('text entry accepts a focus node', (tester) async {
    final focusNode = FocusNode();
    addTearDown(focusNode.dispose);

    await _pumpUiForm(tester, UiTextEntry(focusNode: focusNode));

    expect(_textField(tester).focusNode, focusNode);
  });

  testWidgets('disabled text entry does not call onChanged', (tester) async {
    var value = '';

    await _pumpUiForm(
      tester,
      UiTextEntry(
        enabled: false,
        onChanged: (nextValue) {
          value = nextValue;
        },
      ),
    );

    await tester.enterText(find.byType(TextFormField), 'Ada');

    expect(value, '');
  });

  testWidgets('text entry renders leading icon', (tester) async {
    await _pumpUiForm(
      tester,
      const UiTextEntry(leadingIcon: UiIconKind.search),
    );

    final icon = tester.widget<UiIcon>(find.byType(UiIcon));

    expect(icon.kind, UiIconKind.search);
    expect(icon.size, 16);
  });

  testWidgets('password eye stays compact and toggles without changing text', (
    tester,
  ) async {
    await _pumpUiForm(
      tester,
      const UiPasswordEntry(
        label: 'Password',
        showPasswordLabel: 'Show password',
        hidePasswordLabel: 'Hide password',
        initialValue: 'sample',
        leadingIcon: UiIconKind.lock,
      ),
    );
    final eye = find.byType(UiEyeVisibilityIcon);
    final field = find.byType(TextField);
    expect(tester.getSize(eye), const Size.square(18));
    expect(tester.getCenter(eye).dy, tester.getCenter(field).dy);
    expect(
      tester.getRect(field).right - tester.getRect(eye).right,
      greaterThanOrEqualTo(12),
    );
    expect(_textField(tester).obscureText, isTrue);
    await tester.enterText(field, 'edited');
    await tester.tap(find.byTooltip('Show password'));
    await tester.pump();
    expect(_textField(tester).obscureText, isFalse);
    expect(tester.widget<UiEyeVisibilityIcon>(eye).active, isTrue);
    await tester.pump(const Duration(milliseconds: 100));
    await tester.tap(find.byTooltip('Hide password'));
    await tester.pumpAndSettle();
    expect(_textField(tester).obscureText, isTrue);
    expect(_textField(tester).controller!.text, 'edited');
    expect(tester.getSize(eye), const Size.square(18));
  });

  testWidgets('text entry renders suffix', (tester) async {
    await _pumpUiForm(tester, const UiTextEntry(suffix: Text('Show')));

    expect(find.text('Show'), findsOneWidget);
    expect(_textEntryDecoration(tester).suffixIcon, isA<Text>());
  });

  testWidgets('text entry uses extracted input styling', (tester) async {
    await _pumpUiForm(
      tester,
      const UiTextEntry(placeholder: 'Search', leadingIcon: UiIconKind.search),
    );

    final decoration = _textEntryDecoration(tester);
    final enabledBorder = decoration.enabledBorder as OutlineInputBorder?;

    expect(
      decoration.contentPadding,
      const EdgeInsets.fromLTRB(40, 11, 16, 11),
    );
    expect(decoration.fillColor, _theme.colors.cream1);
    expect(enabledBorder?.borderSide.color, _theme.colors.cream2);
    expect(
      enabledBorder?.borderRadius,
      BorderRadius.circular(_theme.radius.sm),
    );
  });

  testWidgets('text area renders and calls onChanged', (tester) async {
    var value = '';

    await _pumpUiForm(
      tester,
      UiTextArea(
        label: 'Notes',
        placeholder: 'Write a note',
        initialValue: 'Existing note',
        hint: 'Visible to the project team',
        onChanged: (nextValue) {
          value = nextValue;
        },
      ),
    );

    expect(_textField(tester).controller?.text, 'Existing note');

    await tester.enterText(find.byType(TextFormField), 'Line one');

    final field = tester.widget<TextField>(find.byType(TextField));

    expect(find.text('NOTES'), findsOneWidget);
    expect(field.decoration?.hintText, 'Write a note');
    expect(find.text('Visible to the project team'), findsOneWidget);
    expect(value, 'Line one');
    expect(field.minLines, 3);
    expect(field.style?.height, 1.5);
  });

  testWidgets('select entry renders label, value, hint, and error', (
    tester,
  ) async {
    await _pumpUiForm(
      tester,
      const UiSelectEntry(
        label: 'Status',
        value: 'Open',
        hint: 'Choose a status',
      ),
    );

    expect(find.text('STATUS'), findsOneWidget);
    expect(find.text('Open'), findsOneWidget);
    expect(find.text('Choose a status'), findsOneWidget);

    await _pumpUiForm(
      tester,
      const UiSelectEntry(
        label: 'Status',
        value: 'Open',
        error: 'Status is required',
      ),
    );

    final decoration =
        tester.widget<DecoratedBox>(find.byType(DecoratedBox)).decoration
            as BoxDecoration;
    final border = decoration.border as Border?;

    expect(find.text('Status is required'), findsOneWidget);
    expect(border?.top.color, _theme.colors.terracotta);
  });

  testWidgets('select entry calls onPressed', (tester) async {
    var tapCount = 0;

    await _pumpUiForm(
      tester,
      UiSelectEntry(
        value: 'Open',
        onPressed: () {
          tapCount += 1;
        },
      ),
    );

    await tester.tap(find.text('Open'));

    expect(tapCount, 1);
  });

  testWidgets('disabled select entry does not call onPressed', (tester) async {
    var tapCount = 0;

    await _pumpUiForm(
      tester,
      UiSelectEntry(
        value: 'Open',
        enabled: false,
        onPressed: () {
          tapCount += 1;
        },
      ),
    );

    await tester.tap(find.text('Open'));

    expect(tapCount, 0);
  });

  testWidgets('select entry renders trailing down icon', (tester) async {
    await _pumpUiForm(tester, const UiSelectEntry(value: 'Open'));

    final icon = tester.widget<UiIcon>(find.byType(UiIcon));

    expect(icon.kind, UiIconKind.down);
    expect(icon.size, 16);
  });
}

InputDecoration _textEntryDecoration(WidgetTester tester) {
  return _textField(tester).decoration!;
}

TextField _textField(WidgetTester tester) {
  return tester.widget<TextField>(find.byType(TextField));
}

Future<void> _pumpUiForm(WidgetTester tester, Widget child) async {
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
