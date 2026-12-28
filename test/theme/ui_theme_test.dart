import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('of returns the provided theme data', (tester) async {
    const data = UiThemeData.paper();
    late UiThemeData resolved;

    await tester.pumpWidget(
      UiTheme(
        data: data,
        child: Builder(
          builder: (context) {
            resolved = UiTheme.of(context);
            return const SizedBox.shrink();
          },
        ),
      ),
    );

    expect(resolved, same(data));
  });

  testWidgets('maybeOf returns null without UiTheme', (tester) async {
    UiThemeData? resolved = const UiThemeData.paper();

    await tester.pumpWidget(
      Builder(
        builder: (context) {
          resolved = UiTheme.maybeOf(context);
          return const SizedBox.shrink();
        },
      ),
    );

    expect(resolved, isNull);
  });

  testWidgets('of fails clearly without UiTheme', (tester) async {
    FlutterError? error;

    await tester.pumpWidget(
      Builder(
        builder: (context) {
          try {
            UiTheme.of(context);
          } on FlutterError catch (caughtError) {
            error = caughtError;
          }
          return const SizedBox.shrink();
        },
      ),
    );

    expect(error, isNotNull);
    expect(
      error.toString(),
      contains(
        'UiTheme.of() called with a context that does not contain an '
        'UiTheme.',
      ),
    );
    expect(error.toString(), contains('Wrap your widget tree with UiTheme.'));
  });
}
