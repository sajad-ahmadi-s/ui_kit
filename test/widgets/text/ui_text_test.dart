import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(const UiText.body('Body'), isA<StatelessWidget>());
  });

  testWidgets('renders each text variant', (tester) async {
    final cases = <({String renderedText, Widget widget})>[
      (
        renderedText: 'Display text',
        widget: const UiText.display('Display text'),
      ),
      (renderedText: 'H1 text', widget: const UiText.h1('H1 text')),
      (renderedText: 'H2 text', widget: const UiText.h2('H2 text')),
      (renderedText: 'H3 text', widget: const UiText.h3('H3 text')),
      (renderedText: 'Body text', widget: const UiText.body('Body text')),
      (renderedText: 'Small text', widget: const UiText.small('Small text')),
      (
        renderedText: 'Caption text',
        widget: const UiText.caption('Caption text'),
      ),
      (
        renderedText: 'EYEBROW TEXT',
        widget: const UiText.eyebrow('eyebrow text'),
      ),
      (renderedText: 'Mono text', widget: const UiText.mono('Mono text')),
    ];

    for (final entry in cases) {
      await _pumpUiText(tester, entry.widget);

      expect(find.text(entry.renderedText), findsOneWidget);
    }
  });

  testWidgets('maps default styles to theme typography and colors', (
    tester,
  ) async {
    final typography = _theme.typography;
    final colors = _theme.colors;
    final cases =
        <
          ({
            Color color,
            String? fontFamily,
            double fontSize,
            FontWeight fontWeight,
            double? letterSpacing,
            String renderedText,
            Widget widget,
          })
        >[
          (
            color: colors.ink0,
            fontFamily:
                'packages/${UiTypography.fontPackage}/${UiTypography.interTightFontFamily}',
            fontSize: typography.display,
            fontWeight: FontWeight.w600,
            letterSpacing: typography.display * typography.trackingTightEm,
            renderedText: 'Display',
            widget: const UiText.display('Display'),
          ),
          (
            color: colors.ink0,
            fontFamily:
                'packages/${UiTypography.fontPackage}/${UiTypography.interTightFontFamily}',
            fontSize: typography.h1,
            fontWeight: FontWeight.w600,
            letterSpacing: typography.h1 * typography.trackingTightEm,
            renderedText: 'H1',
            widget: const UiText.h1('H1'),
          ),
          (
            color: colors.ink0,
            fontFamily:
                'packages/${UiTypography.fontPackage}/${UiTypography.interTightFontFamily}',
            fontSize: typography.h2,
            fontWeight: FontWeight.w600,
            letterSpacing: typography.h2 * typography.trackingTightEm,
            renderedText: 'H2',
            widget: const UiText.h2('H2'),
          ),
          (
            color: colors.ink0,
            fontFamily:
                'packages/${UiTypography.fontPackage}/${UiTypography.interTightFontFamily}',
            fontSize: typography.h3,
            fontWeight: FontWeight.w600,
            letterSpacing: typography.h3 * typography.trackingTightEm,
            renderedText: 'H3',
            widget: const UiText.h3('H3'),
          ),
          (
            color: colors.ink1,
            fontFamily: null,
            fontSize: typography.body,
            fontWeight: FontWeight.w400,
            letterSpacing: null,
            renderedText: 'Body',
            widget: const UiText.body('Body'),
          ),
          (
            color: colors.ink2,
            fontFamily: null,
            fontSize: typography.sm,
            fontWeight: FontWeight.w400,
            letterSpacing: null,
            renderedText: 'Small',
            widget: const UiText.small('Small'),
          ),
          (
            color: colors.ink3,
            fontFamily: null,
            fontSize: typography.xs,
            fontWeight: FontWeight.w400,
            letterSpacing: null,
            renderedText: 'Caption',
            widget: const UiText.caption('Caption'),
          ),
          (
            color: colors.ink3,
            fontFamily: null,
            fontSize: typography.eyebrow,
            fontWeight: FontWeight.w600,
            letterSpacing: typography.eyebrow * typography.trackingEyebrowEm,
            renderedText: 'EYEBROW',
            widget: const UiText.eyebrow('eyebrow'),
          ),
          (
            color: colors.ink1,
            fontFamily:
                'packages/${UiTypography.fontPackage}/${UiTypography.jetBrainsMonoFontFamily}',
            fontSize: typography.mono,
            fontWeight: FontWeight.w400,
            letterSpacing: null,
            renderedText: 'Mono',
            widget: const UiText.mono('Mono'),
          ),
        ];

    for (final entry in cases) {
      await _pumpUiText(tester, entry.widget);

      final text = tester.widget<Text>(find.text(entry.renderedText));
      final style = text.style;

      expect(style?.color, entry.color);
      expect(style?.fontFamily, entry.fontFamily);
      expect(style?.fontSize, entry.fontSize);
      expect(style?.fontWeight, entry.fontWeight);
      expect(style?.letterSpacing, entry.letterSpacing);
    }
  });

  testWidgets('applies color override', (tester) async {
    const overrideColor = Color(0xFF123456);

    await _pumpUiText(tester, const UiText.body('Body', color: overrideColor));

    final text = tester.widget<Text>(find.text('Body'));

    expect(text.style?.color, overrideColor);
  });

  testWidgets('passes text align, max lines, and overflow to Text', (
    tester,
  ) async {
    await _pumpUiText(
      tester,
      const UiText.body(
        'Body',
        textAlign: TextAlign.center,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
    );

    final text = tester.widget<Text>(find.text('Body'));

    expect(text.textAlign, TextAlign.center);
    expect(text.maxLines, 1);
    expect(text.overflow, TextOverflow.ellipsis);
  });

  testWidgets('eyebrow uppercases text and uses theme tracking', (
    tester,
  ) async {
    await _pumpUiText(tester, const UiText.eyebrow('project team'));

    final text = tester.widget<Text>(find.text('PROJECT TEAM'));

    expect(
      text.style?.letterSpacing,
      _theme.typography.eyebrow * _theme.typography.trackingEyebrowEm,
    );
  });

  testWidgets('does not use CSS stack tokens as Flutter fontFamily values', (
    tester,
  ) async {
    await _pumpUiText(tester, const UiText.display('Display stack test'));
    final display = tester.widget<Text>(find.text('Display stack test'));
    expect(
      display.style?.fontFamily,
      isNot(_theme.typography.displayFontStack),
    );

    await _pumpUiText(tester, const UiText.mono('Mono stack test'));
    final mono = tester.widget<Text>(find.text('Mono stack test'));
    expect(mono.style?.fontFamily, isNot(_theme.typography.monoFontStack));
  });
}

Future<void> _pumpUiText(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    UiTheme(
      data: _theme,
      child: Directionality(textDirection: TextDirection.ltr, child: child),
    ),
  );
}
