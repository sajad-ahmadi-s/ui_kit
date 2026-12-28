import 'package:flutter/painting.dart';

abstract final class UiElevation {
  static const List<BoxShadow> shadow1 = <BoxShadow>[
    BoxShadow(
      color: Color.fromRGBO(20, 20, 30, 0.04),
      offset: Offset(0, 1),
      blurRadius: 3,
    ),
  ];
  static const List<BoxShadow> shadow2 = <BoxShadow>[
    BoxShadow(
      color: Color.fromRGBO(20, 20, 30, 0.28),
      offset: Offset(0, 18),
      blurRadius: 44,
      spreadRadius: -28,
    ),
    BoxShadow(
      color: Color.fromRGBO(20, 20, 30, 0.04),
      offset: Offset(0, 1),
      blurRadius: 3,
    ),
  ];
  static const List<BoxShadow> shadow3 = <BoxShadow>[
    BoxShadow(
      color: Color.fromRGBO(20, 20, 30, 0.34),
      offset: Offset(0, 24),
      blurRadius: 60,
      spreadRadius: -24,
    ),
    BoxShadow(
      color: Color.fromRGBO(20, 20, 30, 0.06),
      offset: Offset(0, 2),
      blurRadius: 6,
    ),
  ];
  static const List<BoxShadow> button = <BoxShadow>[
    BoxShadow(
      color: Color.fromRGBO(20, 20, 30, 0.6),
      offset: Offset(0, 10),
      blurRadius: 22,
      spreadRadius: -12,
    ),
  ];
}
