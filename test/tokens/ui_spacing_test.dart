import 'package:ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('matches spacing tokens', () {
    expect(UiSpacing.sp1, 4);
    expect(UiSpacing.sp2, 8);
    expect(UiSpacing.sp3, 12);
    expect(UiSpacing.sp4, 16);
    expect(UiSpacing.sp5, 20);
    expect(UiSpacing.sp6, 24);
    expect(UiSpacing.sp8, 32);
    expect(UiSpacing.sp10, 40);
    expect(UiSpacing.sp12, 48);
    expect(UiSpacing.sp16, 64);
  });
}
