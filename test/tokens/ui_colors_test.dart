import 'dart:ui';

import 'package:ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('matches surface and ink color tokens', () {
    expect(UiColors.cream0, const Color(0xFFF5F5F7));
    expect(UiColors.cream1, const Color(0xFFFFFFFF));
    expect(UiColors.cream2, const Color(0xFFE7E7EC));
    expect(UiColors.creamShadow, const Color(0xFFD6D6DC));
    expect(UiColors.surfaceMute, const Color(0xFFEFEFF2));
    expect(UiColors.ink0, const Color(0xFF1D1D1F));
    expect(UiColors.ink1, const Color(0xFF2D2D2F));
    expect(UiColors.ink2, const Color(0xFF6E6E73));
    expect(UiColors.ink3, const Color(0xFF8A8A8F));
    expect(UiColors.ink4, const Color(0xFFB0B0B6));
  });

  test('matches primary, semantic, and AI color tokens', () {
    expect(UiColors.sage0, const Color(0xFF1D1D1F));
    expect(UiColors.sage1, const Color(0xFF3A3A3C));
    expect(UiColors.sage2, const Color(0xFFC7C7CC));
    expect(UiColors.sage3, const Color(0xFFF0EFFB));
    expect(UiColors.success, const Color(0xFF2E7D54));
    expect(UiColors.gold, const Color(0xFFC0892E));
    expect(UiColors.terracotta, const Color(0xFFC75A3F));
    expect(UiColors.info, const Color(0xFF5B8DEF));
    expect(UiColors.ai1, const Color(0xFFFFB7A8));
    expect(UiColors.ai2, const Color(0xFFFFA9C9));
    expect(UiColors.ai3, const Color(0xFF9B5CFF));
    expect(UiColors.ai4, const Color(0xFF5B8DEF));
    expect(UiColors.ai5, const Color(0xFF3FB8A8));
    expect(UiColors.aiG1, const Color(0xFFC9B6FF));
    expect(UiColors.aiG2, const Color(0xFFAFC8FF));
  });

  test('matches tint and glow tokens', () {
    expect(UiColors.successTint, const Color.fromRGBO(47, 138, 91, 0.12));
    expect(UiColors.goldTint, const Color.fromRGBO(192, 137, 46, 0.14));
    expect(UiColors.terracottaTint, const Color.fromRGBO(199, 90, 63, 0.14));
    expect(UiColors.infoTint, const Color.fromRGBO(91, 141, 239, 0.12));
    expect(UiColors.aiTint, const Color.fromRGBO(155, 92, 255, 0.12));
    expect(UiColors.glowStrength, 0.4);
  });
}
