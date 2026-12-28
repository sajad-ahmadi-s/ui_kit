import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(const UiSpectrumText('UI Kit Gallery'), isA<StatelessWidget>());
  });

  testWidgets('renders text through direct gradient painting', (tester) async {
    final semantics = tester.ensureSemantics();

    await _pumpUiSpectrumText(tester, const UiSpectrumText('UI Kit Gallery'));

    expect(find.bySemanticsLabel('UI Kit Gallery'), findsOneWidget);
    expect(find.byType(CustomPaint), findsOneWidget);
    expect(find.byType(ShaderMask), findsNothing);
    expect(find.byType(Text), findsNothing);

    semantics.dispose();
  });

  testWidgets('accepts custom style without fallback shadows', (tester) async {
    const style = TextStyle(
      color: Color(0xFF000000),
      fontSize: 28,
      fontWeight: FontWeight.w700,
      height: 0.96,
      shadows: <Shadow>[Shadow(color: Color(0xFF000000), blurRadius: 4)],
    );

    await _pumpUiSpectrumText(
      tester,
      const UiSpectrumText('UI Kit Gallery', style: style),
    );

    final customPaint = tester.widget<CustomPaint>(find.byType(CustomPaint));
    final painter = customPaint.painter as dynamic;

    expect(painter.style.fontSize, style.fontSize);
    expect(painter.style.fontWeight, style.fontWeight);
    expect(painter.style.height, 1);
    expect(painter.style.shadows, isEmpty);
  });

  testWidgets('passes text alignment, max lines, and overflow to Text', (
    tester,
  ) async {
    await _pumpUiSpectrumText(
      tester,
      const UiSpectrumText(
        'UI Kit Gallery',
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );

    final customPaint = tester.widget<CustomPaint>(find.byType(CustomPaint));
    final painter = customPaint.painter as dynamic;

    expect(painter.textAlign, TextAlign.center);
    expect(painter.maxLines, 1);
    expect(painter.overflow, TextOverflow.ellipsis);
  });
}

Future<void> _pumpUiSpectrumText(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    UiTheme(
      data: _theme,
      child: Directionality(textDirection: TextDirection.ltr, child: child),
    ),
  );
}
