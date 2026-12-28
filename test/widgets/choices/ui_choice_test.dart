import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('choice widgets are stateless', () {
    expect(const UiCheckbox(checked: false), isA<StatelessWidget>());
    expect(const UiRadio(selected: false), isA<StatelessWidget>());
    expect(const UiToggle(value: false), isA<StatelessWidget>());
    expect(
      const UiSegmentedChoice(options: <UiSegmentedChoiceOption>[], value: ''),
      isA<StatelessWidget>(),
    );
  });

  testWidgets('checkbox renders checked and unchecked states', (tester) async {
    await _pumpUiChoice(tester, const UiCheckbox(checked: true));

    final checkedDecoration = _animatedDecoration(tester);

    expect(checkedDecoration.color, _theme.colors.sage0);
    expect(find.byType(UiIcon), findsOneWidget);

    await _pumpUiChoice(tester, const UiCheckbox(checked: false));

    final uncheckedDecoration = _animatedDecoration(tester);
    final uncheckedBorder = uncheckedDecoration.border as Border?;

    expect(uncheckedDecoration.color, _theme.colors.cream1);
    expect(uncheckedBorder?.top.color, _theme.colors.creamShadow);
    expect(find.byType(UiIcon), findsNothing);
  });

  testWidgets('checkbox calls onChanged with the next value', (tester) async {
    bool? value;

    await _pumpUiChoice(
      tester,
      UiCheckbox(
        checked: false,
        label: 'Accept',
        onChanged: (nextValue) {
          value = nextValue;
        },
      ),
    );

    await tester.tap(find.text('Accept'));

    expect(value, isTrue);
  });

  testWidgets('disabled checkbox does not call onChanged', (tester) async {
    bool? value;

    await _pumpUiChoice(
      tester,
      UiCheckbox(
        checked: false,
        label: 'Accept',
        enabled: false,
        onChanged: (nextValue) {
          value = nextValue;
        },
      ),
    );

    await tester.tap(find.text('Accept'));

    expect(value, isNull);
  });

  testWidgets('radio renders selected and unselected states', (tester) async {
    await _pumpUiChoice(tester, const UiRadio(selected: true));

    expect(_hasAnimatedCircle(color: _theme.colors.sage0, size: 9), isTrue);

    await _pumpUiChoice(tester, const UiRadio(selected: false));

    final radioDecoration = _animatedDecoration(tester);
    final border = radioDecoration.border as Border?;

    expect(border?.top.color, _theme.colors.creamShadow);
    expect(_hasAnimatedCircle(color: _theme.colors.sage0, size: 9), isFalse);
  });

  testWidgets('radio calls onPressed', (tester) async {
    var tapCount = 0;

    await _pumpUiChoice(
      tester,
      UiRadio(
        selected: false,
        label: 'Email',
        onPressed: () {
          tapCount += 1;
        },
      ),
    );

    await tester.tap(find.text('Email'));

    expect(tapCount, 1);
  });

  testWidgets('disabled radio does not call onPressed', (tester) async {
    var tapCount = 0;

    await _pumpUiChoice(
      tester,
      UiRadio(
        selected: false,
        label: 'Email',
        enabled: false,
        onPressed: () {
          tapCount += 1;
        },
      ),
    );

    await tester.tap(find.text('Email'));

    expect(tapCount, 0);
  });

  testWidgets('toggle renders on and off states', (tester) async {
    await _pumpUiChoice(tester, const UiToggle(value: true));

    expect(_animatedDecoration(tester).color, _theme.colors.ai3);
    expect(_toggleAlignment(tester), AlignmentDirectional.centerEnd);

    await _pumpUiChoice(tester, const UiToggle(value: false));

    expect(_animatedDecoration(tester).color, _theme.colors.creamShadow);
    expect(_toggleAlignment(tester), AlignmentDirectional.centerStart);
  });

  testWidgets('toggle calls onChanged with the next value', (tester) async {
    bool? value;

    await _pumpUiChoice(
      tester,
      UiToggle(
        value: true,
        label: 'Enabled',
        onChanged: (nextValue) {
          value = nextValue;
        },
      ),
    );

    await tester.tap(find.text('Enabled'));

    expect(value, isFalse);
  });

  testWidgets('disabled toggle does not call onChanged', (tester) async {
    bool? value;

    await _pumpUiChoice(
      tester,
      UiToggle(
        value: true,
        label: 'Enabled',
        enabled: false,
        onChanged: (nextValue) {
          value = nextValue;
        },
      ),
    );

    await tester.tap(find.text('Enabled'));

    expect(value, isNull);
  });

  testWidgets('segmented choice renders options', (tester) async {
    await _pumpUiChoice(
      tester,
      const UiSegmentedChoice(
        value: 'day',
        options: <UiSegmentedChoiceOption>[
          UiSegmentedChoiceOption(value: 'day', label: 'Day'),
          UiSegmentedChoiceOption(value: 'week', label: 'Week'),
        ],
      ),
    );

    expect(find.text('Day'), findsOneWidget);
    expect(find.text('Week'), findsOneWidget);
    expect(tester.getSize(find.byType(UiSegmentedChoice)).height, 44);
  });

  testWidgets('segmented choice highlights selected option', (tester) async {
    await _pumpUiChoice(
      tester,
      const UiSegmentedChoice(
        value: 'week',
        options: <UiSegmentedChoiceOption>[
          UiSegmentedChoiceOption(value: 'day', label: 'Day'),
          UiSegmentedChoiceOption(value: 'week', label: 'Week'),
        ],
      ),
    );

    final selectedText = tester.widget<Text>(find.text('Week'));
    final selectedDecoration = _selectedSegmentDecoration(tester);

    expect(selectedText.style?.color, _theme.colors.ink0);
    expect(selectedDecoration.color, _theme.colors.cream1);
    expect(selectedDecoration.boxShadow, _theme.elevation.shadow1);
  });

  testWidgets('segmented choice calls onChanged with selected value', (
    tester,
  ) async {
    String? value;

    await _pumpUiChoice(
      tester,
      UiSegmentedChoice(
        value: 'day',
        options: const <UiSegmentedChoiceOption>[
          UiSegmentedChoiceOption(value: 'day', label: 'Day'),
          UiSegmentedChoiceOption(value: 'week', label: 'Week'),
        ],
        onChanged: (nextValue) {
          value = nextValue;
        },
      ),
    );

    await tester.tap(find.text('Week'));

    expect(value, 'week');
  });

  testWidgets('disabled segmented choice does not call onChanged', (
    tester,
  ) async {
    String? value;

    await _pumpUiChoice(
      tester,
      UiSegmentedChoice(
        value: 'day',
        enabled: false,
        options: const <UiSegmentedChoiceOption>[
          UiSegmentedChoiceOption(value: 'day', label: 'Day'),
          UiSegmentedChoiceOption(value: 'week', label: 'Week'),
        ],
        onChanged: (nextValue) {
          value = nextValue;
        },
      ),
    );

    await tester.tap(find.text('Week'));

    expect(value, isNull);
  });
}

BoxDecoration _animatedDecoration(WidgetTester tester) {
  final container = tester.widget<AnimatedContainer>(
    find.byType(AnimatedContainer).first,
  );

  return container.decoration! as BoxDecoration;
}

bool _hasAnimatedCircle({required Color color, required double size}) {
  return find
      .byWidgetPredicate((widget) {
        if (widget is! AnimatedContainer) {
          return false;
        }

        final decoration = widget.decoration;
        final constraints = widget.constraints;

        return constraints?.minWidth == size &&
            constraints?.maxWidth == size &&
            constraints?.minHeight == size &&
            constraints?.maxHeight == size &&
            decoration is BoxDecoration &&
            decoration.color == color &&
            decoration.shape == BoxShape.circle;
      })
      .evaluate()
      .isNotEmpty;
}

AlignmentGeometry _toggleAlignment(WidgetTester tester) {
  final align = tester.widget<AnimatedAlign>(find.byType(AnimatedAlign));

  return align.alignment;
}

BoxDecoration _selectedSegmentDecoration(WidgetTester tester) {
  final container = tester.widget<AnimatedContainer>(
    find.byWidgetPredicate((widget) {
      if (widget is! AnimatedContainer) {
        return false;
      }

      final decoration = widget.decoration;

      return decoration is BoxDecoration &&
          decoration.boxShadow == _theme.elevation.shadow1;
    }),
  );

  return container.decoration! as BoxDecoration;
}

Future<void> _pumpUiChoice(WidgetTester tester, Widget child) async {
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
