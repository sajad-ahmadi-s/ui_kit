import 'package:ui_kit/ui_kit.dart';
import 'package:material_ui/material_ui.dart' show Material, MaterialApp;
import 'package:flutter/services.dart' show LogicalKeyboardKey;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();
const _childKey = Key('pressable-child');

void main() {
  testWidgets('renders child', (tester) async {
    await _pumpPressable(
      tester,
      UiPressable(onTap: () {}, child: const Text('Press me')),
    );

    expect(find.text('Press me'), findsOneWidget);
  });

  testWidgets('calls onTap', (tester) async {
    var tapCount = 0;

    await _pumpPressable(
      tester,
      UiPressable(
        onTap: () {
          tapCount += 1;
        },
        child: const Text('Save'),
      ),
    );

    await tester.tap(find.text('Save'));

    expect(tapCount, 1);
  });

  testWidgets('does not call onTap when disabled', (tester) async {
    var tapCount = 0;

    await _pumpPressable(
      tester,
      UiPressable(
        enabled: false,
        onTap: () {
          tapCount += 1;
        },
        child: const Text('Save'),
      ),
    );

    await tester.tap(find.text('Save'));

    expect(tapCount, 0);
  });

  testWidgets('applies pressed visual state on pointer down', (tester) async {
    await _pumpPressable(
      tester,
      UiPressable(onTap: () {}, child: _pressableChild()),
    );

    final gesture = await tester.startGesture(_childCenter(tester));
    await tester.pump();

    expect(_animatedScale(tester).scale, 0.94);
    expect(_animatedOpacity(tester).opacity, 0.78);

    await gesture.up();
  });

  testWidgets('returns to normal visual state on pointer up', (tester) async {
    await _pumpPressable(
      tester,
      UiPressable(onTap: () {}, child: _pressableChild()),
    );

    final gesture = await tester.startGesture(_childCenter(tester));
    await tester.pump();
    await gesture.up();
    await tester.pump();

    expect(_animatedScale(tester).scale, 1);
    expect(_animatedOpacity(tester).opacity, 1);
  });

  testWidgets('returns to normal visual state on pointer cancel', (
    tester,
  ) async {
    await _pumpPressable(
      tester,
      UiPressable(onTap: () {}, child: _pressableChild()),
    );

    final gesture = await tester.startGesture(_childCenter(tester));
    await tester.pump();
    await gesture.cancel();
    await tester.pump();

    expect(_animatedScale(tester).scale, 1);
    expect(_animatedOpacity(tester).opacity, 1);
  });

  testWidgets('uses control, surface, and subtle variant defaults', (
    tester,
  ) async {
    final cases =
        <
          ({
            UiPressableVariant variant,
            double pressedScale,
            double pressedOpacity,
          })
        >[
          (
            variant: UiPressableVariant.control,
            pressedScale: 0.94,
            pressedOpacity: 0.78,
          ),
          (
            variant: UiPressableVariant.surface,
            pressedScale: 0.985,
            pressedOpacity: 0.86,
          ),
          (
            variant: UiPressableVariant.subtle,
            pressedScale: 0.99,
            pressedOpacity: 0.92,
          ),
        ];

    for (final entry in cases) {
      await _pumpPressable(
        tester,
        UiPressable(
          variant: entry.variant,
          onTap: () {},
          child: _pressableChild(),
        ),
      );

      final gesture = await tester.startGesture(_childCenter(tester));
      await tester.pump();

      expect(_animatedScale(tester).scale, entry.pressedScale);
      expect(_animatedOpacity(tester).opacity, entry.pressedOpacity);

      await gesture.cancel();
    }
  });

  testWidgets('custom pressedScale and pressedOpacity override defaults', (
    tester,
  ) async {
    await _pumpPressable(
      tester,
      UiPressable(
        pressedScale: 0.88,
        pressedOpacity: 0.5,
        onTap: () {},
        child: _pressableChild(),
      ),
    );

    final gesture = await tester.startGesture(_childCenter(tester));
    await tester.pump();

    expect(_animatedScale(tester).scale, 0.88);
    expect(_animatedOpacity(tester).opacity, 0.5);

    await gesture.cancel();
  });

  testWidgets('does not animate when no callbacks are provided', (
    tester,
  ) async {
    await _pumpPressable(
      tester,
      UiPressable(
        pressedScale: 0.5,
        pressedOpacity: 0.5,
        child: _pressableChild(),
      ),
    );

    final gesture = await tester.startGesture(_childCenter(tester));
    await tester.pump();

    expect(_animatedScale(tester).scale, 1);
    expect(_animatedOpacity(tester).opacity, 1);

    await gesture.up();
  });

  testWidgets('semantics label is present when provided', (tester) async {
    final semantics = tester.ensureSemantics();

    await _pumpPressable(
      tester,
      UiPressable(
        semanticLabel: 'Pressable action',
        onTap: () {},
        child: _pressableChild(),
      ),
    );

    expect(find.bySemanticsLabel('Pressable action'), findsOneWidget);

    semantics.dispose();
  });

  testWidgets('semantics label is excluded when requested', (tester) async {
    final semantics = tester.ensureSemantics();

    await _pumpPressable(
      tester,
      UiPressable(
        excludeFromSemantics: true,
        semanticLabel: 'Pressable action',
        onTap: () {},
        child: _pressableChild(),
      ),
    );

    expect(find.bySemanticsLabel('Pressable action'), findsNothing);

    semantics.dispose();
  });

  testWidgets('keyboard activation calls onTap', (tester) async {
    var tapCount = 0;

    await _pumpPressable(
      tester,
      UiPressable(
        onTap: () {
          tapCount += 1;
        },
        child: const Text('Keyboard action'),
      ),
    );

    await tester.sendKeyEvent(LogicalKeyboardKey.tab);
    await tester.pump();
    await tester.sendKeyEvent(LogicalKeyboardKey.enter);

    expect(tapCount, 1);

    await tester.pump(_theme.motion.fast);
  });
}

AnimatedOpacity _animatedOpacity(WidgetTester tester) {
  return tester.widget<AnimatedOpacity>(find.byType(AnimatedOpacity));
}

AnimatedScale _animatedScale(WidgetTester tester) {
  return tester.widget<AnimatedScale>(find.byType(AnimatedScale));
}

Offset _childCenter(WidgetTester tester) {
  return tester.getCenter(find.byKey(_childKey));
}

Widget _pressableChild() {
  return const SizedBox.square(key: _childKey, dimension: 48);
}

Future<void> _pumpPressable(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Material(
        child: UiTheme(
          data: _theme,
          child: Center(child: child),
        ),
      ),
    ),
  );
}
