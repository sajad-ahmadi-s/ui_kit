import 'dart:ui';

import 'package:ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('exports base token APIs', () {
    expect(UiColors.cream0, const Color(0xFFF5F5F7));
    expect(UiSpacing.sp4, 16);
    expect(UiTypography.body, 14);
  });
}
