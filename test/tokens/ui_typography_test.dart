import 'package:ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('matches font family tokens', () {
    expect(UiTypography.interTightFontFamily, 'Inter Tight');
    expect(UiTypography.jetBrainsMonoFontFamily, 'JetBrains Mono');
    expect(UiTypography.fontPackage, 'ui_kit');
    expect(
      UiTypography.displayFontStack,
      "'Inter Tight', -apple-system, BlinkMacSystemFont, 'SF Pro Display', system-ui, sans-serif",
    );
    expect(
      UiTypography.bodyFontStack,
      "-apple-system, BlinkMacSystemFont, 'SF Pro Text', 'Inter Tight', system-ui, sans-serif",
    );
    expect(
      UiTypography.monoFontStack,
      "'JetBrains Mono', ui-monospace, monospace",
    );
  });

  test('matches font size tokens', () {
    expect(UiTypography.display, 84);
    expect(UiTypography.h1, 46);
    expect(UiTypography.h2, 26);
    expect(UiTypography.h3, 22);
    expect(UiTypography.lead, 16);
    expect(UiTypography.body, 14);
    expect(UiTypography.sm, 13);
    expect(UiTypography.xs, 12);
    expect(UiTypography.eyebrow, 11);
    expect(UiTypography.mono, 11);
  });

  test('matches letter spacing tokens as CSS em values', () {
    expect(UiTypography.trackingTightEm, -0.035);
    expect(UiTypography.trackingEyebrowEm, 0.14);
  });
}
