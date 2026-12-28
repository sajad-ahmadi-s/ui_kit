import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('is stateless', () {
    expect(const UiIcon(kind: UiIconKind.search), isA<StatelessWidget>());
  });

  testWidgets('renders with default size', (tester) async {
    await _pumpUiIcon(tester, const UiIcon(kind: UiIconKind.search));

    final picture = _svgPicture(tester);

    expect(picture.width, 18);
    expect(picture.height, 18);
    expect(_assetLoader(tester).assetName, 'assets/icons/search.svg');
  });

  testWidgets('respects custom size', (tester) async {
    await _pumpUiIcon(
      tester,
      const UiIcon(kind: UiIconKind.search, size: 32),
    );

    final picture = _svgPicture(tester);

    expect(picture.width, 32);
    expect(picture.height, 32);
  });

  testWidgets('passes custom color through currentColor theme', (tester) async {
    const color = Color(0xFF123456);

    await _pumpUiIcon(
      tester,
      const UiIcon(kind: UiIconKind.plus, color: color),
    );

    expect(_assetLoader(tester).theme, const SvgTheme(currentColor: color));
  });

  testWidgets('accepts custom stroke while rendering SVG asset', (
    tester,
  ) async {
    const stroke = 2.5;

    await _pumpUiIcon(
      tester,
      const UiIcon(kind: UiIconKind.plus, stroke: stroke),
    );

    final icon = tester.widget<UiIcon>(find.byType(UiIcon));

    expect(icon.stroke, stroke);
    expect(_assetLoader(tester).assetName, 'assets/icons/plus.svg');
  });

  testWidgets('renders representative extracted SVG assets', (tester) async {
    const expectedAssets = <UiIconKind, String>{
      UiIconKind.search: 'search',
      UiIconKind.bell: 'bell',
      UiIconKind.cog: 'cog',
      UiIconKind.trash: 'trash',
      UiIconKind.team: 'team',
      UiIconKind.dollar: 'dollar',
      UiIconKind.arrowR: 'arrow-r',
      UiIconKind.arrowL: 'arrow-l',
      UiIconKind.calendarX: 'calendar-x',
      UiIconKind.user: 'user',
      UiIconKind.wallet: 'wallet',
    };

    for (final entry in expectedAssets.entries) {
      await _pumpUiIcon(tester, UiIcon(kind: entry.key));

      expect(find.byType(SvgPicture), findsOneWidget);
      expect(_assetLoader(tester).assetName, 'assets/icons/${entry.value}.svg');
    }
  });

  testWidgets('renders chat card icon additions', (tester) async {
    const expectedAssets = <UiIconKind, String>{
      UiIconKind.calendarX: 'calendar-x',
      UiIconKind.user: 'user',
      UiIconKind.wallet: 'wallet',
    };

    for (final entry in expectedAssets.entries) {
      await _pumpUiIcon(tester, UiIcon(kind: entry.key));

      expect(find.byType(SvgPicture), findsOneWidget);
      expect(_assetLoader(tester).assetName, 'assets/icons/${entry.value}.svg');
    }
  });

  testWidgets('renders every extracted icon kind', (tester) async {
    for (final kind in UiIconKind.values) {
      await _pumpUiIcon(tester, UiIcon(kind: kind));

      final loader = _assetLoader(tester);

      expect(find.byType(SvgPicture), findsOneWidget);
      expect(loader.packageName, 'ui_kit');
      expect(loader.assetName, endsWith('.svg'));
    }
  });
}

Future<void> _pumpUiIcon(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    Directionality(
      textDirection: TextDirection.ltr,
      child: Center(child: child),
    ),
  );
  await tester.pumpAndSettle();
}

SvgPicture _svgPicture(WidgetTester tester) {
  return tester.widget<SvgPicture>(find.byType(SvgPicture));
}

SvgAssetLoader _assetLoader(WidgetTester tester) {
  return _svgPicture(tester).bytesLoader as SvgAssetLoader;
}
