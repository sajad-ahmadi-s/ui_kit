import 'package:ui_kit/ui_kit.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('overlay widgets are stateless', () {
    expect(
      const UiDialogShell(title: 'Details', content: Text('Body')),
      isA<StatelessWidget>(),
    );
    expect(
      const UiMenuShell(children: <Widget>[Text('Item')]),
      isA<StatelessWidget>(),
    );
    expect(
      const UiTooltipShell(tooltip: Text('Hint'), child: Text('Trigger')),
      isA<StatelessWidget>(),
    );
    expect(
      const UiTooltip(message: 'Hint', child: Text('Trigger')),
      isA<StatelessWidget>(),
    );
    expect(
      const UiDisclosureShell(
        title: 'More',
        expanded: false,
        child: Text('Details'),
      ),
      isA<StatelessWidget>(),
    );
  });

  testWidgets('UiDialogShell renders all slots and actions', (tester) async {
    await _pumpUiOverlay(
      tester,
      const UiDialogShell(
        title: 'Delete conversation',
        message: 'This action cannot be undone.',
        leading: Text('Leading slot'),
        trailing: Text('Trailing slot'),
        content: Text('Dialog content'),
        actions: <Widget>[Text('Cancel'), Text('Confirm')],
      ),
      expand: true,
    );

    final panelDecoration = _decorationWithColor(tester, _theme.colors.cream1);

    expect(find.text('Delete conversation'), findsOneWidget);
    expect(find.text('This action cannot be undone.'), findsOneWidget);
    expect(find.text('Leading slot'), findsOneWidget);
    expect(find.text('Trailing slot'), findsOneWidget);
    expect(find.text('Dialog content'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
    expect(find.text('Confirm'), findsOneWidget);
    expect(panelDecoration.boxShadow, _theme.elevation.shadow3);
  });

  testWidgets('UiDialogShell has no internal close or scrim dismissal', (
    tester,
  ) async {
    await _pumpUiOverlay(
      tester,
      const UiDialogShell(title: 'Details', content: Text('Body')),
      expand: true,
    );

    await tester.tapAt(const Offset(10, 10));

    expect(find.text('Details'), findsOneWidget);
    expect(find.text('Body'), findsOneWidget);
    expect(_iconFinder(UiIconKind.x), findsNothing);
    expect(find.byType(GestureDetector), findsNothing);
  });

  testWidgets('UiDialogShell renders package close button when provided', (
    tester,
  ) async {
    var closeCount = 0;

    await _pumpUiOverlay(
      tester,
      UiDialogShell(
        title: 'Details',
        content: const Text('Body'),
        onClose: () {
          closeCount += 1;
        },
      ),
      expand: true,
    );

    final closeIcon = _icon(UiIconKind.x, tester);
    expect(
      tester.getCenter(_iconFinder(UiIconKind.x)).dx,
      greaterThan(tester.getCenter(find.text('Details')).dx),
    );
    expect(tester.getSize(find.byType(UiIconButton)), const Size.square(44));
    expect(
      tester.widget<UiIconButton>(find.byType(UiIconButton)).plain,
      isTrue,
    );
    await tester.tap(_iconFinder(UiIconKind.x));

    expect(closeCount, 1);
    expect(closeIcon.size, 24);
    expect(closeIcon.stroke, 2);
    expect(closeIcon.color, _theme.colors.ink1);
  });

  testWidgets('UiDialogShell falls back when UiTheme is absent', (
    tester,
  ) async {
    await tester.pumpWidget(
      const Directionality(
        textDirection: TextDirection.ltr,
        child: SizedBox(
          width: 800,
          height: 600,
          child: UiDialogShell(title: 'Details', content: Text('Body')),
        ),
      ),
    );

    expect(find.text('Details'), findsOneWidget);
    expect(find.text('Body'), findsOneWidget);
  });

  testWidgets('UiMenuShell renders menu items and divider', (tester) async {
    await _pumpUiOverlay(
      tester,
      const UiMenuShell(
        children: <Widget>[
          UiMenuItem(label: 'Open', leadingIcon: UiIconKind.folder),
          UiMenuDivider(),
          UiMenuItem(label: 'Delete', isDanger: true),
        ],
      ),
    );

    final decoration = tester
        .widgetList<DecoratedBox>(find.byType(DecoratedBox))
        .map((box) => box.decoration)
        .whereType<BoxDecoration>()
        .firstWhere((decoration) => decoration.boxShadow != null);
    final deleteText = tester.widget<Text>(find.text('Delete'));

    expect(find.text('Open'), findsOneWidget);
    expect(find.text('Delete'), findsOneWidget);
    expect(decoration.boxShadow, _theme.elevation.shadow3);
    expect(deleteText.style?.color, _theme.colors.terracotta);
    expect(_icon(UiIconKind.folder, tester).size, 20);
  });

  testWidgets('UiMenuItem calls onPressed only when enabled', (tester) async {
    var tapCount = 0;

    await _pumpUiOverlay(
      tester,
      UiMenuShell(
        children: <Widget>[
          UiMenuItem(
            label: 'Open',
            onPressed: () {
              tapCount += 1;
            },
          ),
          UiMenuItem(
            label: 'Disabled',
            enabled: false,
            onPressed: () {
              tapCount += 1;
            },
          ),
        ],
      ),
    );

    await tester.tap(find.text('Open'));
    await tester.tap(find.text('Disabled'));

    final opacity = tester.widget<Opacity>(
      find.ancestor(of: find.text('Disabled'), matching: find.byType(Opacity)),
    );

    expect(tapCount, 1);
    expect(opacity.opacity, 0.4);
  });

  testWidgets('UiTooltip renders child and configures Flutter Tooltip', (
    tester,
  ) async {
    const waitDuration = Duration(milliseconds: 300);
    const showDuration = Duration(seconds: 2);

    await _pumpUiMaterialOverlay(
      tester,
      const UiTooltip(
        message: 'Quick status preview',
        waitDuration: waitDuration,
        showDuration: showDuration,
        child: Text('Hover me'),
      ),
    );

    final tooltip = tester.widget<Tooltip>(find.byType(Tooltip));
    final decoration = tooltip.decoration as BoxDecoration?;

    expect(find.text('Hover me'), findsOneWidget);
    expect(tooltip.message, 'Quick status preview');
    expect(tooltip.waitDuration, waitDuration);
    expect(tooltip.showDuration, showDuration);
    expect(decoration?.color, _theme.colors.ink0);
    expect(decoration?.borderRadius, BorderRadius.circular(_theme.radius.sm));
    expect(decoration?.boxShadow, _theme.elevation.shadow2);
  });

  testWidgets('UiTooltipShell shows and hides controlled tooltip slot', (
    tester,
  ) async {
    await _pumpUiOverlay(
      tester,
      const UiTooltipShell(tooltip: Text('Copied'), child: Text('Copy action')),
    );

    final decoration = _decorationWithColor(tester, _theme.colors.ink0);

    expect(find.text('Copied'), findsOneWidget);
    expect(find.text('Copy action'), findsOneWidget);
    expect(decoration.borderRadius, BorderRadius.circular(_theme.radius.sm));

    await _pumpUiOverlay(
      tester,
      const UiTooltipShell(
        visible: false,
        tooltip: Text('Copied'),
        child: Text('Copy action'),
      ),
    );

    expect(find.text('Copied'), findsNothing);
    expect(find.text('Copy action'), findsOneWidget);
  });

  testWidgets('UiDisclosureShell toggles through onChanged', (tester) async {
    bool? nextOpen;

    await _pumpUiOverlay(
      tester,
      UiDisclosureShell(
        title: 'Advanced',
        expanded: true,
        onChanged: (value) {
          nextOpen = value;
        },
        child: const Text('Advanced settings'),
      ),
    );

    expect(find.text('Advanced settings'), findsOneWidget);
    expect(_icon(UiIconKind.up, tester).size, 16);

    await tester.tap(find.text('Advanced'));

    expect(nextOpen, false);
  });

  testWidgets('UiDisclosureShell hides closed content', (tester) async {
    await _pumpUiOverlay(
      tester,
      const UiDisclosureShell(
        title: 'Advanced',
        expanded: false,
        child: Text('Advanced settings'),
      ),
    );

    expect(find.text('Advanced'), findsOneWidget);
    expect(find.text('Advanced settings'), findsNothing);
    expect(_icon(UiIconKind.down, tester).size, 16);
  });

  testWidgets('UiDisclosureShell disabled state does not call onChanged', (
    tester,
  ) async {
    var tapCount = 0;

    await _pumpUiOverlay(
      tester,
      UiDisclosureShell(
        title: 'Advanced',
        expanded: false,
        enabled: false,
        onChanged: (_) {
          tapCount += 1;
        },
        child: const Text('Advanced settings'),
      ),
    );

    await tester.tap(find.text('Advanced'));

    expect(tapCount, 0);
    expect(find.text('Advanced settings'), findsNothing);
  });

  testWidgets('UiDisclosureShell supports undecorated composition', (
    tester,
  ) async {
    await _pumpUiOverlay(
      tester,
      const UiDisclosureShell(
        title: 'Advanced',
        expanded: false,
        decorated: false,
        child: Text('Advanced settings'),
      ),
    );

    final shellDecoration = find.byWidgetPredicate((widget) {
      if (widget is! DecoratedBox || widget.decoration is! BoxDecoration) {
        return false;
      }

      final decoration = widget.decoration as BoxDecoration;
      final border = decoration.border;

      return decoration.color == _theme.colors.cream1 &&
          border is Border &&
          border.top.color == _theme.colors.cream2;
    });

    expect(shellDecoration, findsNothing);
  });
}

BoxDecoration _decorationWithColor(WidgetTester tester, Color color) {
  final decoratedBox = tester.widget<DecoratedBox>(
    find
        .byWidgetPredicate(
          (widget) =>
              widget is DecoratedBox &&
              widget.decoration is BoxDecoration &&
              (widget.decoration as BoxDecoration).color == color,
        )
        .first,
  );

  return decoratedBox.decoration as BoxDecoration;
}

UiIcon _icon(UiIconKind kind, WidgetTester tester) {
  return tester.widget<UiIcon>(_iconFinder(kind));
}

Finder _iconFinder(UiIconKind kind) {
  return find.byWidgetPredicate(
    (widget) => widget is UiIcon && widget.kind == kind,
  );
}

Future<void> _pumpUiMaterialOverlay(WidgetTester tester, Widget child) async {
  await tester.pumpWidget(
    MaterialApp(
      home: UiTheme(
        data: _theme,
        child: Center(child: child),
      ),
    ),
  );
}

Future<void> _pumpUiOverlay(
  WidgetTester tester,
  Widget child, {
  bool expand = false,
}) async {
  await tester.pumpWidget(
    UiTheme(
      data: _theme,
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: SizedBox(
          width: 800,
          height: 600,
          child: expand ? child : Center(child: child),
        ),
      ),
    ),
  );
}
