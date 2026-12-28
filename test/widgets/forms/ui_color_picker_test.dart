import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:ui_kit/ui_kit.dart';

const options = [
  UiColorOption(value: 'default', label: 'Theme default'),
  UiColorOption(value: 'green', label: 'Green', color: Color(0xFF388454)),
];

Widget fixture({
  required ValueChanged<String> onChanged,
  bool enabled = true,
  TextDirection direction = TextDirection.ltr,
  double textScale = 1,
}) => MaterialApp(
  home: Scaffold(
    body: UiTheme(
      data: const UiThemeData.paper(),
      child: Builder(
        builder: (context) => MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: TextScaler.linear(textScale)),
          child: Directionality(
            textDirection: direction,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: UiColorPicker(
                label: 'Accent color',
                value: 'default',
                options: options,
                enabled: enabled,
                onChanged: onChanged,
              ),
            ),
          ),
        ),
      ),
    ),
  ),
);

void main() {
  testWidgets(
    'swatches expose checked state and accept pointer and keyboard actions',
    (tester) async {
      String? selected;
      await tester.pumpWidget(fixture(onChanged: (value) => selected = value));
      expect(
        tester.getSemantics(find.bySemanticsLabel('Theme default')),
        isSemantics(
          label: 'Theme default',
          hasCheckedState: true,
          isChecked: true,
          isInMutuallyExclusiveGroup: true,
          isEnabled: true,
          hasTapAction: true,
        ),
      );
      expect(
        tester.getSemantics(find.bySemanticsLabel('Green')),
        isSemantics(isChecked: false),
      );
      await tester.tap(find.text('Green'));
      await tester.pumpAndSettle();
      expect(selected, 'green');
      selected = null;
      await tester.sendKeyEvent(LogicalKeyboardKey.tab);
      await tester.sendKeyEvent(LogicalKeyboardKey.space);
      await tester.pumpAndSettle();
      expect(selected, 'default');
    },
  );

  testWidgets('disabled swatches cannot change the preference', (tester) async {
    var changes = 0;
    await tester.pumpWidget(
      fixture(enabled: false, onChanged: (_) => changes++),
    );
    await tester.tap(find.text('Green'));
    await tester.pumpAndSettle();
    expect(changes, 0);
    expect(
      tester.getSemantics(find.bySemanticsLabel('Green')),
      isSemantics(isEnabled: false, hasTapAction: false),
    );
  });

  testWidgets('choices fit a narrow RTL layout with large text', (
    tester,
  ) async {
    tester.view.physicalSize = const Size(320, 900);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    await tester.pumpWidget(
      fixture(onChanged: (_) {}, direction: TextDirection.rtl, textScale: 2),
    );
    expect(tester.takeException(), isNull);
    expect(
      tester.getRect(find.text('Theme default')).left,
      greaterThanOrEqualTo(16),
    );
    expect(
      tester.getRect(find.text('Theme default')).right,
      lessThanOrEqualTo(304),
    );
    expect(
      tester.getSize(find.byType(UiPressable).first).height,
      greaterThanOrEqualTo(44),
    );
  });
}
