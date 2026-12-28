import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('reveal effects are stateless', () {
    expect(const UiRevealMotion(child: Text('Body')), isA<StatelessWidget>());
    expect(
      const UiRevealSwitcher(child: Text('Body')),
      isA<StatelessWidget>(),
    );
  });

  testWidgets('UiRevealMotion renders its child', (tester) async {
    await _pumpRevealEffect(
      tester,
      const UiRevealMotion(child: Text('Loaded content')),
    );

    expect(find.text('Loaded content'), findsOneWidget);
    expect(find.byType(Transform), findsOneWidget);
    expect(find.byType(Opacity), findsOneWidget);
    expect(
      tester.widget<Opacity>(find.byType(Opacity)).alwaysIncludeSemantics,
      isTrue,
    );
  });

  testWidgets('UiRevealMotion starts translated and faded', (tester) async {
    await _pumpRevealEffect(
      tester,
      const UiRevealMotion(child: Text('Loaded content')),
    );

    expect(_translationY(tester), UiRevealMotion.defaultOffsetY);
    expect(_opacity(tester), 0);
  });

  testWidgets('UiRevealMotion ends at zero offset and full opacity', (
    tester,
  ) async {
    const duration = Duration(milliseconds: 120);

    await _pumpRevealEffect(
      tester,
      const UiRevealMotion(duration: duration, child: Text('Loaded content')),
    );

    await tester.pump(duration);

    expect(_translationY(tester), closeTo(0, 0.001));
    expect(_opacity(tester), closeTo(1, 0.001));
  });

  testWidgets('UiRevealMotion uses custom offsetY', (tester) async {
    await _pumpRevealEffect(
      tester,
      const UiRevealMotion(offsetY: 24, child: Text('Loaded content')),
    );

    expect(_translationY(tester), 24);
    expect(_opacity(tester), 0);
  });

  testWidgets('UiRevealMotion handles zero offsetY without invalid opacity', (
    tester,
  ) async {
    await _pumpRevealEffect(
      tester,
      const UiRevealMotion(offsetY: 0, child: Text('Loaded content')),
    );

    expect(_translationY(tester), 0);
    expect(_opacity(tester), 1);
    expect(tester.takeException(), isNull);
  });

  testWidgets('UiRevealMotion supports custom duration and curve', (
    tester,
  ) async {
    const duration = Duration(milliseconds: 180);
    const curve = Curves.easeOutCubic;

    await _pumpRevealEffect(
      tester,
      const UiRevealMotion(
        duration: duration,
        curve: curve,
        child: SizedBox.shrink(),
      ),
    );

    final animation = tester.widget<TweenAnimationBuilder<double>>(
      find.byType(TweenAnimationBuilder<double>),
    );

    expect(animation.duration, duration);
    expect(animation.curve, curve);
  });

  testWidgets('UiRevealSwitcher renders current child', (tester) async {
    await _pumpRevealEffect(
      tester,
      const UiRevealSwitcher(child: Text('Current content')),
    );

    expect(find.text('Current content'), findsOneWidget);
    expect(find.byType(AnimatedSwitcher), findsOneWidget);
  });

  testWidgets('UiRevealSwitcher switches children with fade and slide', (
    tester,
  ) async {
    const duration = Duration(milliseconds: 120);

    await _pumpRevealEffect(
      tester,
      const UiRevealSwitcher(
        duration: duration,
        child: Text('First', key: ValueKey<String>('first')),
      ),
    );

    await _pumpRevealEffect(
      tester,
      const UiRevealSwitcher(
        duration: duration,
        child: Text('Second', key: ValueKey<String>('second')),
      ),
    );
    await tester.pump();

    expect(find.text('First'), findsOneWidget);
    expect(find.text('Second'), findsOneWidget);
    expect(find.byType(FadeTransition), findsWidgets);
    expect(find.byType(SlideTransition), findsWidgets);

    await tester.pump(duration);
  });

  testWidgets('UiRevealSwitcher uses bounded StackFit.expand layout', (
    tester,
  ) async {
    await _pumpBare(
      tester,
      const SizedBox(
        width: 120,
        height: 80,
        child: UiRevealSwitcher(child: SizedBox.shrink()),
      ),
    );

    final stack = tester.widget<Stack>(find.byType(Stack));

    expect(stack.fit, StackFit.expand);
  });

  testWidgets('UiRevealSwitcher uses loose Stack layout when unbounded', (
    tester,
  ) async {
    await _pumpBare(
      tester,
      const Row(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          UiRevealSwitcher(child: SizedBox(width: 40, height: 40)),
        ],
      ),
    );

    final stack = tester.widget<Stack>(find.byType(Stack));

    expect(stack.fit, StackFit.loose);
  });

  testWidgets('UiRevealSwitcher supports custom duration and curves', (
    tester,
  ) async {
    const duration = Duration(milliseconds: 180);
    const switchInCurve = Curves.easeOutCubic;
    const switchOutCurve = Curves.easeInExpo;

    await _pumpRevealEffect(
      tester,
      const UiRevealSwitcher(
        duration: duration,
        switchInCurve: switchInCurve,
        switchOutCurve: switchOutCurve,
        child: SizedBox.shrink(),
      ),
    );

    final switcher = tester.widget<AnimatedSwitcher>(
      find.byType(AnimatedSwitcher),
    );

    expect(switcher.duration, duration);
    expect(switcher.switchInCurve, switchInCurve);
    expect(switcher.switchOutCurve, switchOutCurve);
  });
}

double _opacity(WidgetTester tester) {
  return tester.widget<Opacity>(find.byType(Opacity)).opacity;
}

double _translationY(WidgetTester tester) {
  return tester.widget<Transform>(find.byType(Transform)).transform.storage[13];
}

Future<void> _pumpBare(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: Center(child: child),
    ),
  );
}

Future<void> _pumpRevealEffect(WidgetTester tester, Widget child) async {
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
