import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('paper returns default color foundation values', () {
    const data = UiThemeData.paper();

    expect(data.colors.cream0, UiColors.cream0);
    expect(data.colors.cream1, UiColors.cream1);
    expect(data.colors.cream2, UiColors.cream2);
    expect(data.colors.creamShadow, UiColors.creamShadow);
    expect(data.colors.surfaceMute, UiColors.surfaceMute);
    expect(data.colors.sage0, UiColors.sage0);
    expect(data.colors.sage1, UiColors.sage1);
    expect(data.colors.sage2, UiColors.sage2);
    expect(data.colors.sage3, UiColors.sage3);
    expect(data.colors.ink0, UiColors.ink0);
    expect(data.colors.ink1, UiColors.ink1);
    expect(data.colors.ink2, UiColors.ink2);
    expect(data.colors.ink3, UiColors.ink3);
    expect(data.colors.ink4, UiColors.ink4);
    expect(data.colors.success, UiColors.success);
    expect(data.colors.successTint, UiColors.successTint);
    expect(data.colors.gold, UiColors.gold);
    expect(data.colors.goldTint, UiColors.goldTint);
    expect(data.colors.terracotta, UiColors.terracotta);
    expect(data.colors.terracottaTint, UiColors.terracottaTint);
    expect(data.colors.info, UiColors.info);
    expect(data.colors.infoTint, UiColors.infoTint);
    expect(data.colors.ai1, UiColors.ai1);
    expect(data.colors.ai2, UiColors.ai2);
    expect(data.colors.ai3, UiColors.ai3);
    expect(data.colors.ai4, UiColors.ai4);
    expect(data.colors.ai5, UiColors.ai5);
    expect(data.colors.aiG1, UiColors.aiG1);
    expect(data.colors.aiG2, UiColors.aiG2);
    expect(data.colors.aiTint, UiColors.aiTint);
    expect(data.colors.glowStrength, UiColors.glowStrength);
  });

  test('visual mode factories are available', () {
    const themes = <UiThemeData>[
      UiThemeData.paper(),
      UiThemeData.sand(),
      UiThemeData.mist(),
      UiThemeData.sage(),
      UiThemeData.lavender(),
      UiThemeData.rose(),
      UiThemeData.porcelain(),
      UiThemeData.midnight(),
      UiThemeData.charcoal(),
      UiThemeData.obsidian(),
    ];

    expect(themes, hasLength(10));
  });

  test(
    'dark factory keeps the selected palette accent while changing surfaces',
    () {
      const light = UiThemeData.rose();
      final dark = UiThemeData.darkFrom(accentColor: const Color(0xFFE0557F));

      expect(dark.colors.cream0, isNot(light.colors.cream0));
      expect(dark.colors.cream0.computeLuminance(), lessThan(0.1));
      expect(dark.colors.sage0.computeLuminance(), greaterThan(0.2));
      expect(dark.colors.sage0, isNot(UiColors.sage0));
    },
  );

  test('visual modes return extracted design token colors', () {
    const cases =
        <({String name, UiThemeData theme, _ExpectedThemeColors expected})>[
          (
            name: 'sand',
            theme: UiThemeData.sand(),
            expected: _ExpectedThemeColors(
              cream0: Color(0xFFF6F1E8),
              cream1: Color(0xFFFFFDF7),
              cream2: Color(0xFFE7DECE),
              creamShadow: Color(0xFFD8CDB8),
              surfaceMute: Color(0xFFF0E9DB),
              sage0: Color(0xFF1D1D1F),
              sage3: Color.fromRGBO(192, 132, 58, 0.1),
              ink0: Color(0xFF241F16),
              ink1: Color(0xFF3A3327),
              ink2: Color(0xFF73695A),
              ink3: Color(0xFF9A907D),
              ink4: Color(0xFFC2B8A4),
              success: Color(0xFF3E7D4E),
              successTint: Color.fromRGBO(62, 125, 78, 0.12),
              gold: Color(0xFFB57E2E),
              goldTint: Color.fromRGBO(181, 126, 46, 0.16),
              terracotta: Color(0xFFBE5436),
              terracottaTint: Color.fromRGBO(190, 84, 54, 0.12),
              info: Color(0xFF5B8DEF),
              infoTint: Color.fromRGBO(91, 141, 239, 0.12),
              ai3: Color(0xFFC0843A),
              ai4: Color(0xFFD99441),
              ai5: Color(0xFFE0B45C),
              aiTint: Color.fromRGBO(192, 132, 58, 0.12),
            ),
          ),
          (
            name: 'mist',
            theme: UiThemeData.mist(),
            expected: _ExpectedThemeColors(
              cream0: Color(0xFFEEF2F7),
              cream1: Color(0xFFFFFFFF),
              cream2: Color(0xFFE0E6EF),
              creamShadow: Color(0xFFCDD6E2),
              surfaceMute: Color(0xFFE8EDF4),
              sage0: Color(0xFF1D1D1F),
              sage3: Color.fromRGBO(63, 111, 214, 0.1),
              ink0: Color(0xFF141A24),
              ink1: Color(0xFF2A3340),
              ink2: Color(0xFF5C6675),
              ink3: Color(0xFF8A93A2),
              ink4: Color(0xFFB4BCC8),
              success: Color(0xFF2E7D6B),
              successTint: Color.fromRGBO(46, 125, 107, 0.12),
              gold: Color(0xFFB5803D),
              goldTint: Color.fromRGBO(181, 128, 61, 0.16),
              terracotta: Color(0xFFC75A3F),
              terracottaTint: Color.fromRGBO(199, 90, 63, 0.12),
              info: Color(0xFF3F6FD6),
              infoTint: Color.fromRGBO(63, 111, 214, 0.12),
              ai3: Color(0xFF3F6FD6),
              ai4: Color(0xFF4F8FE0),
              ai5: Color(0xFF4FB6D8),
              aiTint: Color.fromRGBO(63, 111, 214, 0.12),
            ),
          ),
          (
            name: 'sage',
            theme: UiThemeData.sage(),
            expected: _ExpectedThemeColors(
              cream0: Color(0xFFEDF2EE),
              cream1: Color(0xFFFFFFFF),
              cream2: Color(0xFFDCE6DE),
              creamShadow: Color(0xFFC8D6CC),
              surfaceMute: Color(0xFFE6EDE8),
              sage0: Color(0xFF1D1D1F),
              sage3: Color.fromRGBO(63, 167, 123, 0.1),
              ink0: Color(0xFF16201A),
              ink1: Color(0xFF2C362E),
              ink2: Color(0xFF5F6B62),
              ink3: Color(0xFF8A958C),
              ink4: Color(0xFFB4BEB6),
              success: Color(0xFF2E7D54),
              successTint: Color.fromRGBO(46, 125, 84, 0.12),
              gold: Color(0xFFB5803D),
              goldTint: Color.fromRGBO(181, 128, 61, 0.16),
              terracotta: Color(0xFFC75A3F),
              terracottaTint: Color.fromRGBO(199, 90, 63, 0.12),
              info: Color(0xFF4F8FE0),
              infoTint: Color.fromRGBO(79, 143, 224, 0.12),
              ai3: Color(0xFF3FA77B),
              ai4: Color(0xFF4FB88A),
              ai5: Color(0xFF5BBFA0),
              aiTint: Color.fromRGBO(63, 167, 123, 0.12),
            ),
          ),
          (
            name: 'lavender',
            theme: UiThemeData.lavender(),
            expected: _ExpectedThemeColors(
              cream0: Color(0xFFEFEBF7),
              cream1: Color(0xFFFFFFFF),
              cream2: Color(0xFFE2DBF0),
              creamShadow: Color(0xFFD2C9E8),
              surfaceMute: Color(0xFFE9E3F3),
              sage0: Color(0xFF1D1D1F),
              sage3: Color.fromRGBO(122, 79, 214, 0.1),
              ink0: Color(0xFF1C1726),
              ink1: Color(0xFF2E2740),
              ink2: Color(0xFF655C75),
              ink3: Color(0xFF8E85A2),
              ink4: Color(0xFFB8B0C8),
              success: Color(0xFF2E7D54),
              successTint: Color.fromRGBO(46, 125, 84, 0.12),
              gold: Color(0xFFB5803D),
              goldTint: Color.fromRGBO(181, 128, 61, 0.16),
              terracotta: Color(0xFFC75A3F),
              terracottaTint: Color.fromRGBO(199, 90, 63, 0.12),
              info: Color(0xFF6E5CFF),
              infoTint: Color.fromRGBO(110, 92, 255, 0.12),
              ai3: Color(0xFF7A4FD6),
              ai4: Color(0xFF9B5CFF),
              ai5: Color(0xFFB36CE8),
              aiTint: Color.fromRGBO(122, 79, 214, 0.12),
            ),
          ),
          (
            name: 'rose',
            theme: UiThemeData.rose(),
            expected: _ExpectedThemeColors(
              cream0: Color(0xFFF8EEF1),
              cream1: Color(0xFFFFFFFF),
              cream2: Color(0xFFEEDCE3),
              creamShadow: Color(0xFFE4C9D3),
              surfaceMute: Color(0xFFF3E5EB),
              sage0: Color(0xFF1D1D1F),
              sage3: Color.fromRGBO(224, 85, 127, 0.1),
              ink0: Color(0xFF241720),
              ink1: Color(0xFF3A2730),
              ink2: Color(0xFF755C68),
              ink3: Color(0xFFA2858F),
              ink4: Color(0xFFC8B0BC),
              success: Color(0xFF2E7D54),
              successTint: Color.fromRGBO(46, 125, 84, 0.12),
              gold: Color(0xFFB5803D),
              goldTint: Color.fromRGBO(181, 128, 61, 0.16),
              terracotta: Color(0xFFC0392E),
              terracottaTint: Color.fromRGBO(192, 57, 46, 0.12),
              info: Color(0xFF5B8DEF),
              infoTint: Color.fromRGBO(91, 141, 239, 0.12),
              ai3: Color(0xFFE0557F),
              ai4: Color(0xFFF47FA8),
              ai5: Color(0xFFFF9EC2),
              aiTint: Color.fromRGBO(224, 85, 127, 0.12),
            ),
          ),
          (
            name: 'porcelain',
            theme: UiThemeData.porcelain(),
            expected: _ExpectedThemeColors(
              cream0: Color(0xFFF1F3F5),
              cream1: Color(0xFFFFFFFF),
              cream2: Color(0xFFE5E7EA),
              creamShadow: Color(0xFFD4D7DC),
              surfaceMute: Color(0xFFEAEDF0),
              sage0: Color(0xFF1D1D1F),
              sage3: Color.fromRGBO(91, 127, 176, 0.1),
              ink0: Color(0xFF181A1D),
              ink1: Color(0xFF2C3035),
              ink2: Color(0xFF646A72),
              ink3: Color(0xFF8C939C),
              ink4: Color(0xFFB6BCC4),
              success: Color(0xFF2E7D6B),
              successTint: Color.fromRGBO(46, 125, 107, 0.12),
              gold: Color(0xFFB5803D),
              goldTint: Color.fromRGBO(181, 128, 61, 0.16),
              terracotta: Color(0xFFC75A3F),
              terracottaTint: Color.fromRGBO(199, 90, 63, 0.12),
              info: Color(0xFF5B7FB0),
              infoTint: Color.fromRGBO(91, 127, 176, 0.12),
              ai3: Color(0xFF5B7FB0),
              ai4: Color(0xFF6E93C9),
              ai5: Color(0xFF5FB0B8),
              aiTint: Color.fromRGBO(91, 127, 176, 0.12),
            ),
          ),
          (
            name: 'midnight',
            theme: UiThemeData.midnight(),
            expected: _ExpectedThemeColors(
              cream0: Color(0xFF0E1117),
              cream1: Color(0xFF171C24),
              cream2: Color.fromRGBO(255, 255, 255, 0.09),
              creamShadow: Color.fromRGBO(0, 0, 0, 0.5),
              surfaceMute: Color(0xFF1F2530),
              sage0: Color(0xFF9B7CFF),
              sage3: Color.fromRGBO(155, 124, 255, 0.18),
              ink0: Color(0xFFF4F6FA),
              ink1: Color(0xFFDCE0E8),
              ink2: Color(0xFFAEB6C4),
              ink3: Color(0xFF8B93A3),
              ink4: Color(0xFF697184),
              success: Color(0xFF4FC08C),
              successTint: Color.fromRGBO(79, 192, 140, 0.2),
              gold: Color(0xFFE0B24B),
              goldTint: Color.fromRGBO(224, 178, 75, 0.22),
              terracotta: Color(0xFFF0795F),
              terracottaTint: Color.fromRGBO(240, 121, 95, 0.2),
              info: Color(0xFF6E9BFF),
              infoTint: Color.fromRGBO(110, 155, 255, 0.2),
              ai3: Color(0xFF9B7CFF),
              ai4: Color(0xFF6E9BFF),
              ai5: Color(0xFF4FD0C0),
              aiTint: Color.fromRGBO(155, 124, 255, 0.2),
            ),
          ),
          (
            name: 'charcoal',
            theme: UiThemeData.charcoal(),
            expected: _ExpectedThemeColors(
              cream0: Color(0xFF141414),
              cream1: Color(0xFF1E1E20),
              cream2: Color.fromRGBO(255, 255, 255, 0.08),
              creamShadow: Color.fromRGBO(0, 0, 0, 0.55),
              surfaceMute: Color(0xFF26262A),
              sage0: Color(0xFFE0A94B),
              sage3: Color.fromRGBO(224, 169, 75, 0.18),
              ink0: Color(0xFFF6F4F0),
              ink1: Color(0xFFE0DDD6),
              ink2: Color(0xFFB2ADA3),
              ink3: Color(0xFF908B80),
              ink4: Color(0xFF6C675C),
              success: Color(0xFF4FB585),
              successTint: Color.fromRGBO(79, 181, 133, 0.2),
              gold: Color(0xFFE6B84F),
              goldTint: Color.fromRGBO(230, 184, 79, 0.22),
              terracotta: Color(0xFFE8795F),
              terracottaTint: Color.fromRGBO(232, 121, 95, 0.2),
              info: Color(0xFF6E9BD9),
              infoTint: Color.fromRGBO(110, 155, 217, 0.2),
              ai3: Color(0xFFE0A94B),
              ai4: Color(0xFFD9784A),
              ai5: Color(0xFFD9B65C),
              aiTint: Color.fromRGBO(224, 169, 75, 0.2),
            ),
          ),
          (
            name: 'obsidian',
            theme: UiThemeData.obsidian(),
            expected: _ExpectedThemeColors(
              cream0: Color(0xFF0A0A0E),
              cream1: Color(0xFF15151C),
              cream2: Color.fromRGBO(255, 255, 255, 0.1),
              creamShadow: Color.fromRGBO(0, 0, 0, 0.6),
              surfaceMute: Color(0xFF1D1D26),
              sage0: Color(0xFFB06CFF),
              sage3: Color.fromRGBO(176, 108, 255, 0.18),
              ink0: Color(0xFFF4F4FA),
              ink1: Color(0xFFD8D8E4),
              ink2: Color(0xFFA9A9BA),
              ink3: Color(0xFF86869A),
              ink4: Color(0xFF646476),
              success: Color(0xFF45C892),
              successTint: Color.fromRGBO(69, 200, 146, 0.2),
              gold: Color(0xFFE6B84F),
              goldTint: Color.fromRGBO(230, 184, 79, 0.22),
              terracotta: Color(0xFFFF7E63),
              terracottaTint: Color.fromRGBO(255, 126, 99, 0.2),
              info: Color(0xFF5B8DEF),
              infoTint: Color.fromRGBO(91, 141, 239, 0.2),
              ai3: Color(0xFFB06CFF),
              ai4: Color(0xFF5B8DEF),
              ai5: Color(0xFF3FD0B8),
              aiTint: Color.fromRGBO(176, 108, 255, 0.2),
            ),
          ),
        ];

    for (final entry in cases) {
      _expectThemeColors(entry.name, entry.theme.colors, entry.expected);
    }
  });

  testWidgets('existing widgets read colors from a non-paper theme', (
    tester,
  ) async {
    const theme = UiThemeData.midnight();

    await tester.pumpWidget(
      const UiTheme(
        data: theme,
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: Center(child: UiSurface(child: SizedBox.shrink())),
        ),
      ),
    );

    final decoratedBox = tester.widget<DecoratedBox>(find.byType(DecoratedBox));
    final decoration = decoratedBox.decoration as BoxDecoration;
    final border = decoration.border as Border?;

    expect(decoration.color, theme.colors.cream1);
    expect(border?.top.color, theme.colors.cream2);
    expect(decoration.color, isNot(UiColors.cream1));
  });

  test('paper returns default typography foundation values', () {
    const data = UiThemeData.paper();

    expect(data.typography.displayFontStack, UiTypography.displayFontStack);
    expect(data.typography.bodyFontStack, UiTypography.bodyFontStack);
    expect(data.typography.monoFontStack, UiTypography.monoFontStack);
    expect(data.typography.display, UiTypography.display);
    expect(data.typography.h1, UiTypography.h1);
    expect(data.typography.h2, UiTypography.h2);
    expect(data.typography.h3, UiTypography.h3);
    expect(data.typography.lead, UiTypography.lead);
    expect(data.typography.body, UiTypography.body);
    expect(data.typography.sm, UiTypography.sm);
    expect(data.typography.xs, UiTypography.xs);
    expect(data.typography.eyebrow, UiTypography.eyebrow);
    expect(data.typography.mono, UiTypography.mono);
    expect(data.typography.trackingTightEm, UiTypography.trackingTightEm);
    expect(data.typography.trackingEyebrowEm, UiTypography.trackingEyebrowEm);
  });

  test('paper returns default measurement foundation values', () {
    const data = UiThemeData.paper();

    expect(data.spacing.sp1, UiSpacing.sp1);
    expect(data.spacing.sp2, UiSpacing.sp2);
    expect(data.spacing.sp3, UiSpacing.sp3);
    expect(data.spacing.sp4, UiSpacing.sp4);
    expect(data.spacing.sp5, UiSpacing.sp5);
    expect(data.spacing.sp6, UiSpacing.sp6);
    expect(data.spacing.sp8, UiSpacing.sp8);
    expect(data.spacing.sp10, UiSpacing.sp10);
    expect(data.spacing.sp12, UiSpacing.sp12);
    expect(data.spacing.sp16, UiSpacing.sp16);

    expect(data.radius.sm, UiRadius.sm);
    expect(data.radius.md, UiRadius.md);
    expect(data.radius.lg, UiRadius.lg);
    expect(data.radius.xl, UiRadius.xl);
    expect(data.radius.pill, UiRadius.pill);

    expect(data.layout.sidebarWidth, UiLayout.sidebarWidth);
    expect(data.layout.topbarHeight, UiLayout.topbarHeight);
  });

  test('paper returns default elevation and motion foundation values', () {
    const data = UiThemeData.paper();

    expect(data.elevation.shadow1, same(UiElevation.shadow1));
    expect(data.elevation.shadow2, same(UiElevation.shadow2));
    expect(data.elevation.shadow3, same(UiElevation.shadow3));
    expect(data.elevation.button, same(UiElevation.button));
    expect(data.motion.easeOut, UiMotion.easeOut);
    expect(data.motion.fast, UiMotion.fast);
    expect(data.motion.medium, UiMotion.medium);
  });
}

final class _ExpectedThemeColors {
  const _ExpectedThemeColors({
    required this.cream0,
    required this.cream1,
    required this.cream2,
    required this.creamShadow,
    required this.surfaceMute,
    required this.sage0,
    required this.sage3,
    required this.ink0,
    required this.ink1,
    required this.ink2,
    required this.ink3,
    required this.ink4,
    required this.success,
    required this.successTint,
    required this.gold,
    required this.goldTint,
    required this.terracotta,
    required this.terracottaTint,
    required this.info,
    required this.infoTint,
    required this.ai3,
    required this.ai4,
    required this.ai5,
    required this.aiTint,
  });

  final Color cream0;
  final Color cream1;
  final Color cream2;
  final Color creamShadow;
  final Color surfaceMute;
  final Color sage0;
  final Color sage3;
  final Color ink0;
  final Color ink1;
  final Color ink2;
  final Color ink3;
  final Color ink4;
  final Color success;
  final Color successTint;
  final Color gold;
  final Color goldTint;
  final Color terracotta;
  final Color terracottaTint;
  final Color info;
  final Color infoTint;
  final Color ai3;
  final Color ai4;
  final Color ai5;
  final Color aiTint;
}

void _expectThemeColors(
  String mode,
  UiThemeColors colors,
  _ExpectedThemeColors expected,
) {
  expect(colors.cream0, expected.cream0, reason: '$mode cream0');
  expect(colors.cream1, expected.cream1, reason: '$mode cream1');
  expect(colors.cream2, expected.cream2, reason: '$mode cream2');
  expect(colors.creamShadow, expected.creamShadow, reason: '$mode creamShadow');
  expect(colors.surfaceMute, expected.surfaceMute, reason: '$mode surfaceMute');
  expect(colors.sage0, expected.sage0, reason: '$mode sage0');
  expect(colors.sage1, UiColors.sage1, reason: '$mode sage1');
  expect(colors.sage2, UiColors.sage2, reason: '$mode sage2');
  expect(colors.sage3, expected.sage3, reason: '$mode sage3');
  expect(colors.ink0, expected.ink0, reason: '$mode ink0');
  expect(colors.ink1, expected.ink1, reason: '$mode ink1');
  expect(colors.ink2, expected.ink2, reason: '$mode ink2');
  expect(colors.ink3, expected.ink3, reason: '$mode ink3');
  expect(colors.ink4, expected.ink4, reason: '$mode ink4');
  expect(colors.success, expected.success, reason: '$mode success');
  expect(colors.successTint, expected.successTint, reason: '$mode successTint');
  expect(colors.gold, expected.gold, reason: '$mode gold');
  expect(colors.goldTint, expected.goldTint, reason: '$mode goldTint');
  expect(colors.terracotta, expected.terracotta, reason: '$mode terracotta');
  expect(
    colors.terracottaTint,
    expected.terracottaTint,
    reason: '$mode terracottaTint',
  );
  expect(colors.info, expected.info, reason: '$mode info');
  expect(colors.infoTint, expected.infoTint, reason: '$mode infoTint');
  expect(colors.ai1, UiColors.ai1, reason: '$mode ai1');
  expect(colors.ai2, UiColors.ai2, reason: '$mode ai2');
  expect(colors.ai3, expected.ai3, reason: '$mode ai3');
  expect(colors.ai4, expected.ai4, reason: '$mode ai4');
  expect(colors.ai5, expected.ai5, reason: '$mode ai5');
  expect(colors.aiG1, UiColors.aiG1, reason: '$mode aiG1');
  expect(colors.aiG2, UiColors.aiG2, reason: '$mode aiG2');
  expect(colors.aiTint, expected.aiTint, reason: '$mode aiTint');
  expect(
    colors.glowStrength,
    UiColors.glowStrength,
    reason: '$mode glowStrength',
  );
}
