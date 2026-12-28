import 'package:ui_kit/ui_kit.dart';
import 'package:material_ui/material_ui.dart' show CircularProgressIndicator;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('indicator widgets expose expected widget types', () {
    expect(const UiLoadingIndicator(), isA<StatelessWidget>());
    expect(const UiSkeleton(), isA<StatefulWidget>());
    expect(const UiSkeletonGroup(child: SizedBox()), isA<StatefulWidget>());
    expect(const UiProgressBar(value: 0.4), isA<StatelessWidget>());
  });

  testWidgets('UiLoadingIndicator renders themed spinner', (tester) async {
    await _pumpUiIndicator(tester, const UiLoadingIndicator());

    final spinner = tester.widget<CircularProgressIndicator>(
      find.byType(CircularProgressIndicator),
    );

    expect(
      tester.getSize(find.byType(CircularProgressIndicator)),
      const Size.square(18),
    );
    expect(spinner.strokeWidth, 3);
    expect(spinner.color, _theme.colors.primary);
    expect(
      spinner.backgroundColor,
      _theme.colors.primary.withValues(alpha: 0.18),
    );
  });

  testWidgets('UiSkeleton renders shimmer placeholder', (tester) async {
    await _pumpUiIndicator(
      tester,
      const UiSkeleton(width: 120, height: 16, radius: 8),
    );

    final clip = tester.widget<ClipRRect>(find.byType(ClipRRect));
    final gradient = _skeletonGradient(tester);

    expect(tester.getSize(find.byType(ClipRRect)), const Size(120, 16));
    expect(clip.borderRadius, BorderRadius.circular(8));
    expect(gradient.colors, <Color>[
      _theme.colors.cream2,
      _theme.colors.cream0,
      _theme.colors.cream2,
    ]);
    expect(gradient.stops, const <double>[0.18, 0.5, 0.82]);
    expect(gradient.tileMode, TileMode.clamp);
  });

  testWidgets('UiSkeleton shimmer animation moves without timing coupling', (
    tester,
  ) async {
    await _pumpUiIndicator(
      tester,
      const UiSkeleton(width: 120, height: 16, radius: 8),
    );

    final initialTranslateX = _skeletonTranslateX(
      _skeletonGradient(tester),
      const Rect.fromLTWH(0, 0, 120, 16),
    );
    await tester.pump(const Duration(milliseconds: 700));
    final animatedTranslateX = _skeletonTranslateX(
      _skeletonGradient(tester),
      const Rect.fromLTWH(0, 0, 120, 16),
    );

    expect(animatedTranslateX, isNot(initialTranslateX));
  });

  testWidgets('UiSkeletonGroup keeps late-added skeletons in phase', (
    tester,
  ) async {
    final showSecond = ValueNotifier<bool>(false);

    await _pumpUiIndicator(
      tester,
      ValueListenableBuilder<bool>(
        valueListenable: showSecond,
        builder: (context, visible, _) {
          return UiSkeletonGroup(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                const UiSkeleton(
                  key: ValueKey<String>('skeleton-a'),
                  width: 120,
                ),
                if (visible)
                  const UiSkeleton(
                    key: ValueKey<String>('skeleton-b'),
                    width: 120,
                  ),
              ],
            ),
          );
        },
      ),
    );

    await tester.pump(const Duration(milliseconds: 500));
    showSecond.value = true;
    await tester.pump();

    final firstTranslateX = _skeletonTranslateXForKey(tester, 'skeleton-a');
    final secondTranslateX = _skeletonTranslateXForKey(tester, 'skeleton-b');

    expect(firstTranslateX, secondTranslateX);
  });

  testWidgets('UiProgressBar renders clamped progress fill', (tester) async {
    await _pumpUiIndicator(tester, const UiProgressBar(value: 1.4, width: 200));

    final fraction = tester.widget<FractionallySizedBox>(
      find.byType(FractionallySizedBox),
    );
    final decorations = tester
        .widgetList<DecoratedBox>(find.byType(DecoratedBox))
        .toList();
    final track = decorations.first.decoration as BoxDecoration;
    final fill = decorations.last.decoration as BoxDecoration;

    expect(fraction.widthFactor, 1);
    expect(track.color, _theme.colors.cream2);
    expect(fill.color, _theme.colors.sage0);
    expect(tester.getSize(find.byType(ClipRRect)), const Size(200, 8));
  });

  testWidgets('UiProgressBar can render spectrum fill', (tester) async {
    await _pumpUiIndicator(
      tester,
      const UiProgressBar(value: 0.42, width: 200, gradient: true),
    );

    final fraction = tester.widget<FractionallySizedBox>(
      find.byType(FractionallySizedBox),
    );
    final decorations = tester
        .widgetList<DecoratedBox>(find.byType(DecoratedBox))
        .toList();
    final fill = decorations.last.decoration as BoxDecoration;
    final gradient = fill.gradient as LinearGradient?;

    expect(fraction.widthFactor, 0.42);
    expect(fill.color, isNull);
    expect(gradient?.colors, <Color>[
      _theme.colors.ai3,
      _theme.colors.ai4,
      _theme.colors.ai5,
    ]);
  });
}

BoxDecoration _firstDecoration(WidgetTester tester) {
  final decoratedBox = tester.widget<DecoratedBox>(
    find.byType(DecoratedBox).first,
  );
  return decoratedBox.decoration as BoxDecoration;
}

LinearGradient _skeletonGradient(WidgetTester tester) {
  final decoration = _firstDecoration(tester);
  return decoration.gradient! as LinearGradient;
}

double _skeletonTranslateXForKey(WidgetTester tester, String keyValue) {
  final skeletonFinder = find.byKey(ValueKey<String>(keyValue));
  final decoratedBoxFinder = find.descendant(
    of: skeletonFinder,
    matching: find.byType(DecoratedBox),
  );
  final decoratedBox = tester.widget<DecoratedBox>(decoratedBoxFinder.first);
  final decoration = decoratedBox.decoration as BoxDecoration;
  final gradient = decoration.gradient! as LinearGradient;

  return _skeletonTranslateX(gradient, const Rect.fromLTWH(0, 0, 120, 14));
}

double _skeletonTranslateX(LinearGradient gradient, Rect bounds) {
  final transform = gradient.transform?.transform(bounds);
  if (transform == null) {
    return 0;
  }
  return transform.storage[12];
}

Future<void> _pumpUiIndicator(WidgetTester tester, Widget child) async {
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
