import 'package:ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('matches radius tokens', () {
    expect(UiRadius.sm, 6);
    expect(UiRadius.md, 10);
    expect(UiRadius.lg, 14);
    expect(UiRadius.xl, 18);
    expect(UiRadius.pill, 999);
  });
}
