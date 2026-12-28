import 'package:flutter/animation.dart';

abstract final class UiMotion {
  static const double easeOutX1 = 0.22;
  static const double easeOutY1 = 0.8;
  static const double easeOutX2 = 0.36;
  static const double easeOutY2 = 1;
  static const Cubic easeOut = Cubic(
    easeOutX1,
    easeOutY1,
    easeOutX2,
    easeOutY2,
  );
  static const Duration fast = Duration(milliseconds: 120);
  static const Duration medium = Duration(milliseconds: 400);
}
