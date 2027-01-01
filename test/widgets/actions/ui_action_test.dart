import 'package:ui_kit/ui_kit.dart';
import 'package:material_ui/material_ui.dart' show CircularProgressIndicator;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(
      const UiAction.primary(label: 'Save', onPressed: null),
      isA<StatelessWidget>(),
    );
  });

  testWidgets('renders label', (tester) async {
    await _pumpUiAction(
      tester,
      UiAction.primary(label: 'Continue', onPressed: () {}),
    );

    expect(find.text('Continue'), findsOneWidget);
  });

  testWidgets('tap calls onPressed', (tester) async {
    var tapCount = 0;

    await _pumpUiAction(
      tester,
      UiAction.primary(
        label: 'Save',
        onPressed: () {
          tapCount += 1;
        },
      ),
    );

    await tester.tap(find.text('Save'));

    expect(find.byType(UiPressable), findsOneWidget);
    expect(tapCount, 1);
  });

  testWidgets('disabled action does not call onPressed', (tester) async {
    await _pumpUiAction(
      tester,
      const UiAction.primary(label: 'Save', onPressed: null),
    );

    await tester.tap(find.text('Save'));

    final opacity = tester.widget<Opacity>(find.byType(Opacity));

    expect(opacity.opacity, 0.4);
  });

  testWidgets('loading action does not call onPressed', (tester) async {
    var tapCount = 0;

    await _pumpUiAction(
      tester,
      UiAction.primary(
        label: 'Save',
        isLoading: true,
        onPressed: () {
          tapCount += 1;
        },
      ),
    );

    await tester.tap(find.text('Save'));

    final spinner = tester.widget<CircularProgressIndicator>(
      find.byType(CircularProgressIndicator),
    );

    expect(tapCount, 0);
    expect(spinner.strokeWidth, 2);
    expect(spinner.color, _theme.colors.onPrimary);
  });

  testWidgets('loading action does not render leading or trailing glyphs', (
    tester,
  ) async {
    await _pumpUiAction(
      tester,
      UiAction.primary(
        label: 'Send',
        isLoading: true,
        leadingIcon: UiIconKind.plus,
        trailingIcon: UiIconKind.right,
        onPressed: () {},
      ),
    );

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    expect(find.text('Send'), findsOneWidget);
    expect(find.byType(UiIcon), findsNothing);
  });

  testWidgets('action variants render with expected styles', (tester) async {
    final cases =
        <
          ({
            Widget widget,
            Color background,
            Color foreground,
            Color border,
            List<BoxShadow>? shadows,
            String label,
          })
        >[
          (
            widget: UiAction.primary(label: 'Primary', onPressed: () {}),
            background: _theme.colors.primaryFill,
            foreground: _theme.colors.onPrimary,
            border: _theme.colors.primaryFill,
            shadows: _theme.elevation.button,
            label: 'Primary',
          ),
          (
            widget: UiAction.secondary(label: 'Secondary', onPressed: () {}),
            background: _theme.colors.cream1,
            foreground: _theme.colors.primary,
            border: _theme.colors.creamShadow,
            shadows: null,
            label: 'Secondary',
          ),
          (
            widget: UiAction.quiet(label: 'Quiet', onPressed: () {}),
            background: const Color(0x00000000),
            foreground: _theme.colors.primary,
            border: const Color(0x00000000),
            shadows: null,
            label: 'Quiet',
          ),
          (
            widget: UiAction.gold(label: 'Gold', onPressed: () {}),
            background: _theme.colors.gold,
            foreground: const Color(0xFF000000),
            border: _theme.colors.gold,
            shadows: const <BoxShadow>[
              BoxShadow(
                color: Color.fromRGBO(192, 137, 46, 0.6),
                offset: Offset(0, 10),
                blurRadius: 22,
                spreadRadius: -12,
              ),
            ],
            label: 'Gold',
          ),
          (
            widget: UiAction.danger(label: 'Danger', onPressed: () {}),
            background: _theme.colors.cream1,
            foreground: _theme.colors.terracotta,
            border: _theme.colors.terracottaTint,
            shadows: null,
            label: 'Danger',
          ),
        ];

    for (final entry in cases) {
      await _pumpUiAction(tester, entry.widget);

      final decoration = _decoration(tester);
      final border = decoration.border as Border?;
      final text = tester.widget<Text>(find.text(entry.label));

      expect(decoration.color, entry.background);
      expect(border?.top.color, entry.border);
      expect(decoration.boxShadow, entry.shadows);
      expect(text.style?.color, entry.foreground);
    }
  });

  testWidgets('small, medium, and large sizes render', (tester) async {
    final cases =
        <
          ({
            UiActionSize size,
            EdgeInsets padding,
            double fontSize,
            String label,
          })
        >[
          (
            size: UiActionSize.small,
            padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 15),
            fontSize: 13,
            label: 'Small',
          ),
          (
            size: UiActionSize.medium,
            padding: const EdgeInsets.symmetric(vertical: 11, horizontal: 20),
            fontSize: 14,
            label: 'Medium',
          ),
          (
            size: UiActionSize.large,
            padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 28),
            fontSize: 15,
            label: 'Large',
          ),
        ];

    for (final entry in cases) {
      await _pumpUiAction(
        tester,
        UiAction.primary(
          label: entry.label,
          size: entry.size,
          onPressed: () {},
        ),
      );

      final padding = tester.widget<Padding>(find.byType(Padding));
      final text = tester.widget<Text>(find.text(entry.label));

      expect(padding.padding, entry.padding);
      expect(text.style?.fontSize, entry.fontSize);
    }
  });

  for (final (direction, label, font) in [
    (TextDirection.ltr, 'New exam', 'packages/ui_kit/Inter Tight'),
    (TextDirection.rtl, 'آزمون جدید', 'packages/ui_kit/Vazirmatn'),
  ]) {
    testWidgets('action label aligns with icon in $direction', (tester) async {
      await tester.pumpWidget(
        UiTheme(
          data: _theme,
          child: Directionality(
            textDirection: direction,
            child: Center(
              child: UiAction.primary(
                label: label,
                leadingIcon: UiIconKind.plus,
                onPressed: () {},
              ),
            ),
          ),
        ),
      );
      final text = tester.widget<Text>(find.text(label));
      expect(text.style!.fontFamily, font);
      expect(text.style!.height, 1);
      expect(
        tester.getCenter(find.text(label)).dy,
        closeTo(tester.getCenter(find.byType(UiIcon)).dy, .01),
      );
    });
  }

  testWidgets('leading and trailing glyphs render', (tester) async {
    await _pumpUiAction(
      tester,
      UiAction.primary(
        label: 'Send',
        leadingIcon: UiIconKind.plus,
        trailingIcon: UiIconKind.right,
        onPressed: () {},
      ),
    );

    final icons = tester.widgetList<UiIcon>(find.byType(UiIcon)).toList();

    expect(icons, hasLength(2));
    expect(icons.first.kind, UiIconKind.plus);
    expect(icons.last.kind, UiIconKind.right);
    expect(icons.first.size, 15);
    expect(icons.last.size, 15);
    expect(icons.first.stroke, 2);
    expect(icons.last.stroke, 2);
  });
}

BoxDecoration _decoration(WidgetTester tester) {
  final decoratedBox = tester.widget<DecoratedBox>(find.byType(DecoratedBox));
  return decoratedBox.decoration as BoxDecoration;
}

Future<void> _pumpUiAction(WidgetTester tester, Widget child) async {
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
