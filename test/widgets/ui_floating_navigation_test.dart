import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  testWidgets('navigation moves a single indicator and uses neutral icons', (
    tester,
  ) async {
    var selected = 1;
    await tester.pumpWidget(
      MaterialApp(
        home: UiTheme(
          data: const UiThemeData.paper(),
          child: StatefulBuilder(
            builder: (context, update) => Scaffold(
              bottomNavigationBar: UiFloatingNavigation(
                selectedIndex: selected,
                onSelected: (index) => update(() => selected = index),
                items: const [
                  UiNavigationItem(label: 'Contacts', icon: UiIconKind.user),
                  UiNavigationItem(label: 'Chats', icon: UiIconKind.chat),
                  UiNavigationItem(label: 'Settings', icon: UiIconKind.cog),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    await tester.tap(find.text('Settings'));
    await tester.pump(const Duration(milliseconds: 60));
    expect(find.byType(AnimatedAlign), findsOneWidget);
    final colors = const UiThemeData.paper().colors;
    for (final icon in tester.widgetList<UiIcon>(find.byType(UiIcon))) {
      expect(icon.color, anyOf(colors.ink0, colors.ink2));
    }
    await tester.pumpAndSettle();
    expect(selected, 2);
  });

  testWidgets(
    'docked tabs animate to filled icons and respect reduced motion',
    (tester) async {
      Future<void> show(int index, {bool reduce = false}) => tester.pumpWidget(
        MaterialApp(
          home: MediaQuery(
            data: MediaQueryData(disableAnimations: reduce),
            child: UiTheme(
              data: const UiThemeData.paper(),
              child: Scaffold(
                bottomNavigationBar: UiFloatingNavigation(
                  docked: true,
                  selectedIndex: index,
                  onSelected: (_) {},
                  items: const [
                    UiNavigationItem(
                      label: 'Contacts',
                      icon: UiIconKind.user,
                      selectedIcon: UiIconKind.userFilled,
                    ),
                    UiNavigationItem(
                      label: 'Chats',
                      icon: UiIconKind.chat,
                      selectedIcon: UiIconKind.chatFilled,
                    ),
                    UiNavigationItem(
                      label: 'Settings',
                      icon: UiIconKind.cog,
                      selectedIcon: UiIconKind.cogFilled,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
      await show(1);
      await tester.pumpAndSettle();
      expect(find.byType(UiChatsIcon), findsOneWidget);
      expect(find.byType(UiContactsIcon), findsOneWidget);
      expect(find.byType(UiSettingsIcon), findsOneWidget);
      await show(0);
      await tester.pump(const Duration(milliseconds: 80));
      expect(tester.hasRunningAnimations, isTrue);
      await tester.pumpAndSettle();
      await show(2, reduce: true);
      expect(tester.hasRunningAnimations, isFalse);
    },
  );
}
