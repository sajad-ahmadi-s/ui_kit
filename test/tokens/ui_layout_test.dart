import 'package:ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('matches layout tokens', () {
    expect(UiLayout.sidebarWidth, 244);
    expect(UiLayout.topbarHeight, 64);
  });
}
