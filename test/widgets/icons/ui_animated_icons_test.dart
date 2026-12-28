import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:ui_kit/ui_kit.dart';

void main() {
  const theme = UiThemeData(
    typography: UiThemeTypography(body: 19),
    motion: UiThemeMotion(medium: Duration(milliseconds: 300)),
  );
  test('accent changes preserve typography and motion', () {
    final next = theme.withAccent(const Color(0xff008855));
    expect(next.typography.body, 19);
    expect(next.motion.medium, const Duration(milliseconds: 300));
  });
  testWidgets(
    'controlled icons reverse during motion and respect reduced motion',
    (tester) async {
      Future<void> render(bool active, {bool reduce = false}) =>
          tester.pumpWidget(
            MediaQuery(
              data: MediaQueryData(disableAnimations: reduce),
              child: UiTheme(
                data: theme,
                child: Row(
                  textDirection: TextDirection.ltr,
                  children: [
                    UiMenuCloseIcon(isOpen: active, size: 32),
                    UiPlayPauseIcon(isPlaying: active),
                    UiPlusCloseIcon(isOpen: active),
                    UiSearchCloseIcon(isOpen: active),
                    UiSendStopIcon(isSending: active),
                    UiArrowCheckIcon(confirmed: active),
                    UiEyeVisibilityIcon(isHidden: active),
                    UiBookmarkIcon(isSaved: active),
                    UiHeartIcon(isLiked: active),
                    UiChevronIcon(expanded: active),
                    UiContactsIcon(selected: active),
                    UiChatsIcon(selected: active),
                    UiSettingsIcon(selected: active),
                  ],
                ),
              ),
            ),
          );
      await render(false);
      expect(
        tester.getSize(find.byType(UiMenuCloseIcon)),
        const Size.square(32),
      );
      expect(tester.hasRunningAnimations, isFalse);
      await render(true);
      await tester.pump(const Duration(milliseconds: 140));
      expect(tester.hasRunningAnimations, isTrue);
      await render(false);
      await tester.pumpAndSettle();
      expect(tester.hasRunningAnimations, isFalse);
      await render(true, reduce: true);
      await render(false, reduce: true);
      expect(tester.hasRunningAnimations, isFalse);
    },
  );
}
