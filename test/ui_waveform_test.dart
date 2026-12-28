import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  testWidgets('waveform seeking respects the reading direction', (
    tester,
  ) async {
    for (final direction in TextDirection.values) {
      double? position;
      await tester.pumpWidget(
        Directionality(
          textDirection: direction,
          child: UiTheme(
            data: const UiThemeData.paper(),
            child: Center(
              child: SizedBox(
                width: 200,
                child: UiWaveform(
                  label: 'Seek',
                  peaks: const [0, .4, 1],
                  position: .5,
                  onSeek: (value) => position = value,
                ),
              ),
            ),
          ),
        ),
      );
      final rect = tester.getRect(find.byType(UiWaveform));
      expect(rect.height, 44);
      await tester.tapAt(rect.centerLeft + const Offset(50, 0));
      expect(position, direction == TextDirection.ltr ? 0.25 : 0.75);
    }
  });
}
