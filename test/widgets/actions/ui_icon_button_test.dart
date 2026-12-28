import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  testWidgets(
    'long press is independent of normal taps and disabled while loading',
    (tester) async {
      var holds = 0;
      var taps = 0;
      for (final loading in [false, true]) {
        await _pumpIconButton(
          tester,
          UiIconButton(
            icon: UiIconKind.send,
            tooltip: 'Send',
            isLoading: loading,
            onPressed: () => taps++,
            onLongPress: () => holds++,
          ),
        );
        await tester.longPress(find.byType(UiIconButton));
        expect(holds, 1);
        expect(taps, loading ? 1 : 0);
        await tester.tap(find.byType(UiIconButton));
        expect(taps, 1);
      }
    },
  );

  test('is stateless', () {
    expect(const UiIconButton(icon: UiIconKind.bell), isA<StatelessWidget>());
  });

  testWidgets('renders icon and calls onPressed', (tester) async {
    var tapCount = 0;

    await _pumpIconButton(
      tester,
      UiIconButton(
        icon: UiIconKind.search,
        onPressed: () {
          tapCount += 1;
        },
      ),
    );

    await tester.tap(find.byType(UiIconButton));

    final icon = tester.widget<UiIcon>(find.byType(UiIcon));

    expect(find.byType(UiPressable), findsOneWidget);
    expect(tapCount, 1);
    expect(icon.kind, UiIconKind.search);
  });

  testWidgets('applies active and disabled styles', (tester) async {
    await _pumpIconButton(
      tester,
      const UiIconButton(icon: UiIconKind.cog, active: true),
    );

    final activeDecoration = _decoration(tester);
    expect(activeDecoration.color, _theme.colors.primaryFill);

    await _pumpIconButton(
      tester,
      const UiIconButton(icon: UiIconKind.cog, onPressed: null),
    );

    final opacity = tester.widget<Opacity>(find.byType(Opacity));
    expect(opacity.opacity, 0.4);
  });

  testWidgets('press uses shared visual feedback', (tester) async {
    await _pumpIconButton(
      tester,
      UiIconButton(icon: UiIconKind.search, onPressed: () {}),
    );

    final gesture = await tester.startGesture(
      tester.getCenter(find.byType(UiIconButton)),
    );
    await tester.pump();

    final scale = tester.widget<AnimatedScale>(find.byType(AnimatedScale));
    final opacity = tester.widget<AnimatedOpacity>(
      find.byType(AnimatedOpacity),
    );

    expect(scale.scale, 0.94);
    expect(opacity.opacity, 0.78);

    await gesture.up();
  });
}

BoxDecoration _decoration(WidgetTester tester) {
  final decorated = tester.widget<DecoratedBox>(find.byType(DecoratedBox));
  return decorated.decoration as BoxDecoration;
}

Future<void> _pumpIconButton(WidgetTester tester, Widget child) async {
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
