import 'dart:math' as math;

import 'package:ui_kit/ui_kit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  testWidgets('renders current percentage', (tester) async {
    await _pumpSlider(tester, const UiSlider(value: 0.6));

    expect(find.text('60%'), findsOneWidget);
  });

  testWidgets('changing slider calls onChanged', (tester) async {
    double? changed;

    await _pumpSlider(
      tester,
      UiSlider(
        value: 0.6,
        onChanged: (value) {
          changed = value;
        },
      ),
    );

    final center = tester.getCenter(find.byType(UiSlider));
    await tester.tapAt(Offset(center.dx + 80, center.dy));
    await tester.pump();

    expect(changed, isNotNull);
  });

  testWidgets('emits multiple values while dragging', (tester) async {
    final changedValues = <double>[];

    await _pumpSlider(
      tester,
      _SliderHarness(
        initialValue: 0.1,
        onChanged: (value) {
          changedValues.add(value);
        },
      ),
    );

    final sliderRect = tester.getRect(find.byType(UiSlider));
    final gesture = await tester.startGesture(
      Offset(sliderRect.left + 20, sliderRect.center.dy),
    );
    await tester.pump();
    await gesture.moveTo(Offset(sliderRect.left + 120, sliderRect.center.dy));
    await tester.pump();
    await gesture.moveTo(Offset(sliderRect.left + 170, sliderRect.center.dy));
    await tester.pump();
    await gesture.moveTo(Offset(sliderRect.left + 220, sliderRect.center.dy));
    await tester.pump();
    await gesture.up();
    await tester.pump();

    expect(changedValues.length, greaterThan(2));
    expect(changedValues.first, lessThan(changedValues.last));
  });

  testWidgets('disabled slider does not emit changes', (tester) async {
    double? changed;

    await _pumpSlider(
      tester,
      UiSlider(
        value: 0.6,
        enabled: false,
        onChanged: (value) {
          changed = value;
        },
      ),
    );

    await tester.tap(find.byType(UiSlider));
    await tester.pump();

    expect(changed, isNull);
  });

  testWidgets('value clamps to min and max', (tester) async {
    await _pumpSlider(tester, const UiSlider(value: 1.7));

    expect(find.text('100%'), findsOneWidget);

    await _pumpSlider(tester, const UiSlider(value: -0.3));

    expect(find.text('0%'), findsOneWidget);
  });

  testWidgets('custom min and max still work', (tester) async {
    final changedValues = <double>[];

    await _pumpSlider(
      tester,
      _SliderHarness(
        initialValue: 15,
        min: 10,
        max: 20,
        onChanged: (value) {
          changedValues.add(value);
        },
      ),
    );

    expect(find.text('50%'), findsOneWidget);

    final sliderRect = tester.getRect(find.byType(UiSlider));
    final gesture = await tester.startGesture(
      Offset(sliderRect.left + 10, sliderRect.center.dy),
    );
    await tester.pump();
    await gesture.moveTo(Offset(sliderRect.left - 200, sliderRect.center.dy));
    await tester.pump();
    await gesture.moveTo(Offset(sliderRect.right + 200, sliderRect.center.dy));
    await tester.pump();
    await gesture.up();
    await tester.pump();

    expect(changedValues, isNotEmpty);
    expect(changedValues.every((value) => value >= 10 && value <= 20), isTrue);
    expect(changedValues.reduce(math.max), greaterThan(15));
  });
}

Future<void> _pumpSlider(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    MaterialApp(
      home: Material(
        child: UiTheme(
          data: _theme,
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: Center(child: SizedBox(width: 320, child: child)),
          ),
        ),
      ),
    ),
  );
}

final class _SliderHarness extends StatefulWidget {
  const _SliderHarness({
    required this.initialValue,
    required this.onChanged,
    this.min = 0,
    this.max = 1,
  });

  final double initialValue;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  @override
  State<_SliderHarness> createState() {
    return _SliderHarnessState();
  }
}

final class _SliderHarnessState extends State<_SliderHarness> {
  late double _value;

  @override
  void initState() {
    super.initState();
    _value = widget.initialValue;
  }

  @override
  Widget build(BuildContext context) {
    return UiSlider(
      value: _value,
      min: widget.min,
      max: widget.max,
      onChanged: (value) {
        setState(() {
          _value = value;
        });
        widget.onChanged(value);
      },
    );
  }
}
