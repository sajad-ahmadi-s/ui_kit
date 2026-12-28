import 'dart:typed_data';

import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('is stateless', () {
    expect(const UiAvatar(name: 'Ada Lovelace'), isA<StatelessWidget>());
  });

  testWidgets('renders initials fallback', (tester) async {
    await _pumpAvatar(tester, const UiAvatar(name: 'Ada Lovelace'));
    expect(find.text('AL'), findsOneWidget);

    await _pumpAvatar(tester, const UiAvatar(name: ''));
    expect(find.text('?'), findsOneWidget);
  });

  testWidgets('renders image when provided', (tester) async {
    await _pumpAvatar(
      tester,
      UiAvatar(
        name: 'Ada Lovelace',
        image: MemoryImage(Uint8List.fromList(_transparentPng)),
      ),
    );

    expect(find.text('AL'), findsNothing);
  });

  testWidgets('falls back to initials when image fails to load', (tester) async {
    await _pumpAvatar(
      tester,
      const UiAvatar(
        name: 'Ada Lovelace',
        image: NetworkImage('https://invalid.example/avatar.png'),
      ),
    );
    await tester.pump();

    expect(find.text('AL'), findsOneWidget);
  });
}

Future<void> _pumpAvatar(WidgetTester tester, Widget child) async {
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

const _transparentPng = <int>[
  0x89,
  0x50,
  0x4E,
  0x47,
  0x0D,
  0x0A,
  0x1A,
  0x0A,
  0x00,
  0x00,
  0x00,
  0x0D,
  0x49,
  0x48,
  0x44,
  0x52,
  0x00,
  0x00,
  0x00,
  0x01,
  0x00,
  0x00,
  0x00,
  0x01,
  0x08,
  0x06,
  0x00,
  0x00,
  0x00,
  0x1F,
  0x15,
  0xC4,
  0x89,
  0x00,
  0x00,
  0x00,
  0x0A,
  0x49,
  0x44,
  0x41,
  0x54,
  0x78,
  0x9C,
  0x63,
  0x00,
  0x01,
  0x00,
  0x00,
  0x05,
  0x00,
  0x01,
  0x0D,
  0x0A,
  0x2D,
  0xB4,
  0x00,
  0x00,
  0x00,
  0x00,
  0x49,
  0x45,
  0x4E,
  0x44,
  0xAE,
  0x42,
  0x60,
  0x82,
];
