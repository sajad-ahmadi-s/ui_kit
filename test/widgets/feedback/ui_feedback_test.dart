import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';

const _theme = UiThemeData.paper();

void main() {
  test('feedback widgets are stateless', () {
    expect(const UiInlineMessage(title: 'Notice'), isA<StatelessWidget>());
    expect(const UiToastShell(title: 'Saved'), isA<StatelessWidget>());
    expect(const UiEmptyState(title: 'No records'), isA<StatelessWidget>());
    expect(const UiStatusLabel(label: 'Open'), isA<StatelessWidget>());
  });

  testWidgets('UiInlineMessage renders message content and tone', (
    tester,
  ) async {
    await _pumpUiFeedback(
      tester,
      const UiInlineMessage(
        title: 'Sync complete',
        message: 'All records are current.',
        tone: UiFeedbackTone.danger,
      ),
    );

    final decoration = _firstDecoration(tester);
    final border = decoration.border as Border?;
    final icon = _firstIcon(tester);

    expect(find.text('Sync complete'), findsOneWidget);
    expect(find.text('All records are current.'), findsOneWidget);
    expect(decoration.color, _theme.colors.terracottaTint);
    expect(border?.top.color, _theme.colors.terracotta.withValues(alpha: 0.14));
    expect(icon.kind, UiIconKind.alert);
    expect(icon.color, _theme.colors.terracotta);
  });

  testWidgets('UiInlineMessage close callback is tapped explicitly', (
    tester,
  ) async {
    var closeCount = 0;

    await _pumpUiFeedback(
      tester,
      UiInlineMessage(
        title: 'Draft saved',
        onClose: () {
          closeCount += 1;
        },
      ),
    );

    await tester.tap(_iconFinder(UiIconKind.x));

    expect(closeCount, 1);
  });

  testWidgets('UiToastShell renders transient shell content', (tester) async {
    await _pumpUiFeedback(
      tester,
      const UiToastShell(
        title: 'Sent',
        subtitle: 'The message is on its way.',
        tone: UiFeedbackTone.warning,
      ),
    );

    final decoration = _firstDecoration(tester);
    final border = decoration.border as Border?;
    final icon = _firstIcon(tester);

    expect(find.text('Sent'), findsOneWidget);
    expect(find.text('The message is on its way.'), findsOneWidget);
    expect(decoration.color, _theme.colors.cream1);
    expect(border?.top.color, _theme.colors.cream2);
    expect(decoration.boxShadow, _theme.elevation.shadow3);
    expect(icon.kind, UiIconKind.alert);
    expect(icon.color, _theme.colors.terracotta);
  });

  testWidgets('UiToastShell close callback is tapped explicitly', (
    tester,
  ) async {
    var closeCount = 0;

    await _pumpUiFeedback(
      tester,
      UiToastShell(
        title: 'Saved',
        onClose: () {
          closeCount += 1;
        },
      ),
    );

    await tester.tap(_iconFinder(UiIconKind.x));

    expect(closeCount, 1);
  });

  testWidgets('UiToastShell keeps close icon on trailing side', (
    tester,
  ) async {
    await _pumpUiFeedback(
      tester,
      UiToastShell(
        title: 'Saved',
        subtitle: 'Calendar synced.',
        onClose: () {},
      ),
    );

    final toastRect = tester.getRect(find.byType(UiToastShell));
    final closeRect = tester.getRect(_iconFinder(UiIconKind.x));

    expect(closeRect.center.dx, greaterThan(toastRect.center.dx));
    expect(toastRect.right - closeRect.right, lessThanOrEqualTo(24));
  });

  testWidgets('UiToastShell action callback is tapped explicitly', (
    tester,
  ) async {
    var actionCount = 0;

    await _pumpUiFeedback(
      tester,
      UiToastShell(
        title: 'Unable to reach Chat. Please try again.',
        tone: UiFeedbackTone.danger,
        actionLabel: 'Retry',
        onAction: () {
          actionCount += 1;
        },
      ),
    );

    expect(
      find.text('Unable to reach Chat. Please try again.'),
      findsOneWidget,
    );
    await tester.tap(find.text('Retry'));
    expect(actionCount, 1);
  });

  testWidgets('UiToastShell keeps action on trailing side', (tester) async {
    await _pumpUiFeedback(
      tester,
      UiToastShell(
        title: 'Unable to reach Chat. Please try again.',
        actionLabel: 'Retry',
        onAction: () {},
      ),
    );

    final toastRect = tester.getRect(find.byType(UiToastShell));
    final actionRect = tester.getRect(find.text('Retry'));

    expect(actionRect.center.dx, greaterThan(toastRect.center.dx));
    expect(toastRect.right - actionRect.right, lessThanOrEqualTo(24));
  });

  testWidgets('UiEmptyState renders default icon and action slot', (
    tester,
  ) async {
    await _pumpUiFeedback(
      tester,
      const UiEmptyState(
        title: 'No conversations',
        subtitle: 'New threads will appear here.',
        action: Text('Create'),
      ),
    );

    final icon = _firstIcon(tester);

    expect(find.text('No conversations'), findsOneWidget);
    expect(find.text('New threads will appear here.'), findsOneWidget);
    expect(find.text('Create'), findsOneWidget);
    expect(icon.kind, UiIconKind.folder);
    expect(icon.size, 28);
  });

  testWidgets('UiStatusLabel renders status tone and dot', (tester) async {
    await _pumpUiFeedback(
      tester,
      const UiStatusLabel(
        label: 'Active',
        tone: UiStatusLabelTone.danger,
        showDot: true,
      ),
    );

    final decoration = _firstDecoration(tester);
    final text = tester.widget<Text>(find.text('Active'));

    expect(decoration.color, _theme.colors.terracottaTint);
    expect(text.style?.color, _theme.colors.terracotta);
    expect(text.style?.fontSize, 11.5);
    expect(find.byType(SizedBox), findsWidgets);
  });
}

BoxDecoration _firstDecoration(WidgetTester tester) {
  final decoratedBox = tester.widget<DecoratedBox>(
    find.byType(DecoratedBox).first,
  );
  return decoratedBox.decoration as BoxDecoration;
}

UiIcon _firstIcon(WidgetTester tester) {
  return tester.widget<UiIcon>(find.byType(UiIcon).first);
}

Finder _iconFinder(UiIconKind kind) {
  return find.byWidgetPredicate(
    (widget) => widget is UiIcon && widget.kind == kind,
  );
}

Future<void> _pumpUiFeedback(WidgetTester tester, Widget child) async {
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
