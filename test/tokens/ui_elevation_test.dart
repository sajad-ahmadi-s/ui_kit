import 'dart:ui';

import 'package:ui_kit/ui_kit.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('matches Flutter box shadow tokens', () {
    expect(
      UiElevation.shadow1.single.color,
      const Color.fromRGBO(20, 20, 30, 0.04),
    );
    expect(UiElevation.shadow1.single.offset, const Offset(0, 1));
    expect(UiElevation.shadow1.single.blurRadius, 3);

    expect(UiElevation.shadow2.first.offset, const Offset(0, 18));
    expect(UiElevation.shadow2.first.blurRadius, 44);
    expect(UiElevation.shadow2.first.spreadRadius, -28);

    expect(UiElevation.shadow3.first.offset, const Offset(0, 24));
    expect(UiElevation.shadow3.first.blurRadius, 60);
    expect(UiElevation.shadow3.first.spreadRadius, -24);

    expect(UiElevation.button.single.offset, const Offset(0, 10));
    expect(UiElevation.button.single.blurRadius, 22);
    expect(UiElevation.button.single.spreadRadius, -12);
  });
}
