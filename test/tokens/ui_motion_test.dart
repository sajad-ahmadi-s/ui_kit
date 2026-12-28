import 'package:ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('matches motion tokens', () {
    expect(UiMotion.easeOutX1, 0.22);
    expect(UiMotion.easeOutY1, 0.8);
    expect(UiMotion.easeOutX2, 0.36);
    expect(UiMotion.easeOutY2, 1);
    expect(UiMotion.fast, const Duration(milliseconds: 120));
    expect(UiMotion.medium, const Duration(milliseconds: 400));
  });
}
