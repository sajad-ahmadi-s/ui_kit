import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

import '../example/lib/main.dart' as gallery;
import '../example/lib/src/sections/iconography_section.dart';

void main() {
  testWidgets('gallery renders Components and supports RTL', (tester) async {
    await tester.binding.setSurfaceSize(const Size(390, 844));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    gallery.main();
    await tester.pump();
    await tester.pump();
    expect(find.text('Components'), findsWidgets);
    expect(find.bySemanticsLabel('UI Kit Gallery'), findsWidgets);
    expect(find.text('PROJECT'), findsWidgets);
    expect(find.text('OWNER'), findsWidgets);
    expect(find.text('Sam Rivera'), findsWidgets);
    expect(find.text('Project overview'), findsOneWidget);
    expect(find.text('ANIMATED ICONS'), findsOneWidget);
    Future<void> checkIcon<T extends Widget>(bool Function(T) active) async {
      final target = find.descendant(
        of: find.byType(IconographySection),
        matching: find.byType(T),
      );
      await tester.ensureVisible(target);
      await tester.pump();
      expect(tester.getSize(target), const Size.square(32));
      await tester.tap(target);
      await tester.pump();
      expect(active(tester.widget<T>(target)), isTrue);
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tap(target);
      await tester.pump();
      expect(active(tester.widget<T>(target)), isFalse);
    }

    await checkIcon<UiMenuCloseIcon>((icon) => icon.active);
    await checkIcon<UiPlusCloseIcon>((icon) => icon.active);
    await checkIcon<UiPlayPauseIcon>((icon) => icon.active);
    await checkIcon<UiChevronIcon>((icon) => icon.active);
    await checkIcon<UiSearchCloseIcon>((icon) => icon.active);
    await checkIcon<UiSendStopIcon>((icon) => icon.active);
    await checkIcon<UiArrowCheckIcon>((icon) => icon.active);
    await checkIcon<UiEyeVisibilityIcon>((icon) => icon.active);
    await checkIcon<UiBookmarkIcon>((icon) => icon.active);
    await checkIcon<UiHeartIcon>((icon) => icon.active);
    await tester.binding.setSurfaceSize(const Size(800, 600));
    await tester.pump();
    final toggle = find.byType(UiToggle).first;
    await tester.tap(toggle);
    await tester.pump();
    expect(Directionality.of(tester.element(toggle)), TextDirection.rtl);
  });
}
