import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  testWidgets('UiFadeIn renders its child', (tester) async {
    await _pumpUiEffect(
      tester,
      const UiFadeIn(child: Text('Loaded content')),
    );

    expect(find.text('Loaded content'), findsOneWidget);
    expect(find.byType(Opacity), findsOneWidget);
  });

  testWidgets('UiFadeIn accepts custom duration', (tester) async {
    const duration = Duration(milliseconds: 180);

    await _pumpUiEffect(
      tester,
      const UiFadeIn(duration: duration, child: SizedBox.shrink()),
    );

    final animation = tester.widget<TweenAnimationBuilder<double>>(
      find.byType(TweenAnimationBuilder<double>),
    );

    expect(animation.duration, duration);
  });

  testWidgets('UiSpectrumGradient renders its child with theme colors', (
    tester,
  ) async {
    final radius = BorderRadius.circular(12);

    await _pumpUiEffect(
      tester,
      UiSpectrumGradient(borderRadius: radius, child: const Text('AI')),
    );

    final decoration =
        tester.widget<DecoratedBox>(find.byType(DecoratedBox)).decoration
            as BoxDecoration;
    final gradient = decoration.gradient as LinearGradient?;

    expect(find.text('AI'), findsOneWidget);
    expect(decoration.borderRadius, radius);
    expect(gradient?.colors, <Color>[
      _theme.colors.ai3,
      _theme.colors.ai4,
      _theme.colors.ai5,
    ]);
    expect(gradient?.stops, const <double>[0, 0.46, 0.86]);
  });
}

Future<void> _pumpUiEffect(WidgetTester tester, Widget child) async {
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
