import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(
      const UiAvatarGroup(people: <UiAvatarPerson>[]),
      isA<StatelessWidget>(),
    );
  });

  testWidgets('renders visible avatars and overflow bubble', (tester) async {
    await _pumpGroup(
      tester,
      const UiAvatarGroup(
        max: 4,
        people: <UiAvatarPerson>[
          UiAvatarPerson(name: 'AB'),
          UiAvatarPerson(name: 'CD'),
          UiAvatarPerson(name: 'EF'),
          UiAvatarPerson(name: 'GH'),
          UiAvatarPerson(name: 'IJ'),
        ],
      ),
    );

    expect(find.byType(UiAvatar), findsNWidgets(4));
    expect(find.text('+1'), findsOneWidget);
  });

  testWidgets('empty group renders nothing', (tester) async {
    await _pumpGroup(
      tester,
      const UiAvatarGroup(people: <UiAvatarPerson>[]),
    );

    expect(find.byType(UiAvatar), findsNothing);
    expect(find.text('+1'), findsNothing);
  });
}

Future<void> _pumpGroup(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    UiTheme(
      data: _theme,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: Center(child: child),
      ),
    ),
  );
}
