import 'dart:math' as math;
import 'dart:ui' show ClipOp;

import 'package:flutter/widgets.dart';
import 'package:ui_kit/src/theme/ui_theme.dart';

/// Decorative icon. The parent button owns the action and accessible label.
final class UiMenuCloseIcon extends _MotionIcon {
  const UiMenuCloseIcon({
    required bool isOpen,
    super.key,
    super.size,
    super.color,
    super.duration,
  }) : super(active: isOpen, kind: _Kind.menu);
}

final class UiPlusCloseIcon extends _MotionIcon {
  const UiPlusCloseIcon({
    required bool isOpen,
    super.key,
    super.size,
    super.color,
    super.duration,
  }) : super(active: isOpen, kind: _Kind.plus);
}

final class UiChevronIcon extends _MotionIcon {
  const UiChevronIcon({
    required bool expanded,
    super.key,
    super.size,
    super.color,
    super.duration,
  }) : super(active: expanded, kind: _Kind.chevron);
}

final class UiPlayPauseIcon extends _MotionIcon {
  const UiPlayPauseIcon({
    required bool isPlaying,
    super.key,
    super.size,
    super.color,
    super.duration,
  }) : super(active: isPlaying, kind: _Kind.play);
}

final class UiSearchCloseIcon extends _MotionIcon {
  const UiSearchCloseIcon({
    required bool isOpen,
    super.key,
    super.size,
    super.color,
    super.duration,
  }) : super(active: isOpen, kind: _Kind.search);
}

final class UiSendStopIcon extends _MotionIcon {
  const UiSendStopIcon({
    required bool isSending,
    super.key,
    super.size,
    super.color,
    super.duration,
  }) : super(active: isSending, kind: _Kind.send);
}

final class UiArrowCheckIcon extends _MotionIcon {
  const UiArrowCheckIcon({
    required bool confirmed,
    super.key,
    super.size,
    super.color,
    super.duration,
  }) : super(active: confirmed, kind: _Kind.arrow);
}

final class UiEyeVisibilityIcon extends _MotionIcon {
  const UiEyeVisibilityIcon({
    required bool isHidden,
    super.key,
    super.size,
    super.color,
    super.duration,
  }) : super(active: isHidden, kind: _Kind.eye);
}

final class UiBookmarkIcon extends _MotionIcon {
  const UiBookmarkIcon({
    required bool isSaved,
    super.key,
    super.size,
    super.color,
    super.duration,
  }) : super(active: isSaved, kind: _Kind.bookmark);
}

final class UiHeartIcon extends _MotionIcon {
  const UiHeartIcon({
    required bool isLiked,
    super.key,
    super.size,
    super.color,
    super.duration,
  }) : super(active: isLiked, kind: _Kind.heart);
}

final class UiContactsIcon extends _MotionIcon {
  const UiContactsIcon({
    required bool selected,
    super.key,
    super.size,
    super.color,
    super.duration = const Duration(milliseconds: 300),
  }) : super(active: selected, kind: _Kind.contacts);
}

final class UiChatsIcon extends _MotionIcon {
  const UiChatsIcon({
    required bool selected,
    super.key,
    super.size,
    super.color,
    super.duration = const Duration(milliseconds: 300),
  }) : super(active: selected, kind: _Kind.chats);
}

final class UiSettingsIcon extends _MotionIcon {
  const UiSettingsIcon({
    required bool selected,
    super.key,
    super.size,
    super.color,
    super.duration = const Duration(milliseconds: 300),
  }) : super(active: selected, kind: _Kind.settings);
}

enum _Kind {
  contacts,
  chats,
  settings,
  menu,
  plus,
  chevron,
  play,
  search,
  send,
  arrow,
  eye,
  bookmark,
  heart,
}

abstract class _MotionIcon extends StatelessWidget {
  const _MotionIcon({
    required this.active,
    required _Kind kind,
    super.key,
    this.size,
    this.color,
    this.duration,
  }) : _kind = kind,
       assert(size == null || size > 0);
  final bool active;
  final _Kind _kind;
  final double? size;
  final Color? color;
  final Duration? duration;
  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.maybeOf(context);
    final icons = IconTheme.of(context);
    final dimension = size ?? icons.size ?? 24;
    final ink =
        color ?? icons.color ?? theme?.colors.ink0 ?? const Color(0xff000000);
    final target = active ? 1.0 : 0.0;
    final reduced = MediaQuery.maybeDisableAnimationsOf(context) ?? false;
    return TweenAnimationBuilder<double>(
      key: ValueKey(reduced),
      tween: Tween(begin: target, end: target),
      duration: reduced
          ? Duration.zero
          : duration ??
                theme?.motion.medium ??
                const Duration(milliseconds: 420),
      curve: Curves.easeInOutCubic,
      builder: (context, t, child) => SizedBox.square(
        dimension: dimension,
        child: CustomPaint(painter: _Glyph(_kind, t, ink)),
      ),
    );
  }
}

final class _Glyph extends CustomPainter {
  const _Glyph(this.kind, this.t, this.color);
  final _Kind kind;
  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final unit = size.shortestSide / 24;
    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(unit);
    final pen = Paint()
      ..color = color
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    void bar(double y, double angle) {
      canvas.save();
      canvas.translate(0, y);
      canvas.rotate(angle);
      canvas.drawLine(const Offset(-10.8, 0), const Offset(10.8, 0), pen);
      canvas.restore();
    }

    switch (kind) {
      case _Kind.contacts:
      case _Kind.chats:
      case _Kind.settings:
        _paintNavigation(canvas);
      case _Kind.menu:
        canvas.rotate(math.pi * t / 2);
        final gap = 6.25 * (1 - t);
        bar(-gap, -math.pi * t / 4);
        bar(gap, math.pi * t / 4);
        if (t < 1) {
          final w = 10.8 * (1 - t);
          pen.color = color.withValues(alpha: color.a * (1 - t));
          canvas.drawLine(Offset(-w, 0), Offset(w, 0), pen);
        }
      case _Kind.plus:
        canvas.rotate(math.pi * t / 4);
        bar(0, 0);
        bar(0, math.pi / 2);
      case _Kind.chevron:
        canvas.rotate(math.pi * t);
        canvas.drawLine(const Offset(-7, -3.5), const Offset(0, 3.5), pen);
        canvas.drawLine(const Offset(0, 3.5), const Offset(7, -3.5), pen);
      case _Kind.search:
        // Flatten the lens along one diagonal and extend the handle across it.
        canvas.rotate(math.pi / 4);
        final radius = 7 * (1 - t);
        final halfLength = 7 + 3 * t;
        if (t == 1) {
          canvas.drawLine(const Offset(0, -10), const Offset(0, 10), pen);
        } else {
          canvas.drawOval(
            Rect.fromCenter(
              center: Offset(-math.sqrt2 * (1 - t), 0),
              width: radius * 2,
              height: halfLength * 2,
            ),
            pen..style = PaintingStyle.stroke,
          );
        }
        canvas.drawLine(Offset(5.6 - 15.6 * t, 0), Offset(11 - t, 0), pen);
      case _Kind.send:
        // Separate the two sides of the tip as the tail notch closes.
        canvas.drawPath(
          Path()
            ..moveTo(-9 + 2 * t, -8 + t)
            ..lineTo(10 - 3 * t, -7 * t)
            ..lineTo(10 - 3 * t, 7 * t)
            ..lineTo(-9 + 2 * t, 8 - t)
            ..lineTo(-7, 1.6 * (1 - t))
            ..lineTo(2 - 9 * t, 0)
            ..lineTo(-7, -1.6 * (1 - t))
            ..close(),
          pen,
        );
      case _Kind.arrow:
        final tip = Offset(9 - t, -5 * t);
        final wing = 6 * (1 - t);
        canvas.drawPath(
          Path()
            ..moveTo(-9 + 2 * t, 0)
            ..lineTo(-2 * t, 5 * t)
            ..lineTo(tip.dx, tip.dy)
            ..moveTo(tip.dx - wing, tip.dy - wing)
            ..lineTo(tip.dx, tip.dy)
            ..lineTo(tip.dx - wing, tip.dy + wing),
          pen
            ..style = PaintingStyle.stroke
            ..strokeJoin = StrokeJoin.round,
        );
      case _Kind.eye:
        // Leave a clear margin around the slash on any background.
        canvas.save();
        if (t > 0) {
          canvas.rotate(math.pi / 4);
          canvas.clipRect(
            Rect.fromLTRB(-14, -2.4, -14 + 28 * t, 2.4),
            clipOp: ClipOp.difference,
          );
          canvas.rotate(-math.pi / 4);
        }
        canvas.drawPath(
          Path()
            ..moveTo(-10, 0)
            ..cubicTo(-6, -7, -3, -7, 0, -7)
            ..cubicTo(3, -7, 6, -7, 10, 0)
            ..cubicTo(6, 7, 3, 7, 0, 7)
            ..cubicTo(-3, 7, -6, 7, -10, 0)
            ..close(),
          pen
            ..style = PaintingStyle.stroke
            ..strokeJoin = StrokeJoin.round,
        );
        canvas.drawCircle(Offset.zero, 3, pen);
        canvas.restore();
        if (t > 0) {
          final end = -9 + 18 * t;
          canvas.drawLine(const Offset(-9, -9), Offset(end, end), pen);
        }
      case _Kind.bookmark:
      case _Kind.heart:
        final outline = kind == _Kind.bookmark
            ? (Path()
                ..moveTo(-7, 9)
                ..lineTo(-7, -7)
                ..quadraticBezierTo(-7, -9, -5, -9)
                ..lineTo(5, -9)
                ..quadraticBezierTo(7, -9, 7, -7)
                ..lineTo(7, 9)
                ..lineTo(0, 5)
                ..close())
            : (Path()
                ..moveTo(0, 9)
                ..cubicTo(-2, 7, -10, 2, -10, -3.5)
                ..cubicTo(-10, -9, -4, -11, 0, -6)
                ..cubicTo(4, -11, 10, -9, 10, -3.5)
                ..cubicTo(10, 2, 2, 7, 0, 9)
                ..close());
        canvas.drawPath(
          outline,
          pen
            ..style = PaintingStyle.stroke
            ..strokeJoin = StrokeJoin.round,
        );
        if (t > 0) {
          canvas.clipRect(Rect.fromLTRB(-12, 9 - 18 * t, 12, 12));
          canvas.drawPath(outline, pen..style = PaintingStyle.fill);
        }
      case _Kind.play:
        // Split the triangle into two quadrilaterals that become pause bars.
        for (final right in [false, true]) {
          final x0 = right ? 1 + t : -6.0;
          final x1 = right ? 8 - 2 * t : 1 - 3 * t;
          final h0 = right ? 4 + 4 * t : 8.0;
          final h1 = right ? 8 * t : 4 + 4 * t;
          canvas.drawPath(
            Path()
              ..moveTo(x0, -h0)
              ..lineTo(x1, -h1)
              ..lineTo(x1, h1)
              ..lineTo(x0, h0)
              ..close(),
            pen,
          );
        }
    }
    canvas.restore();
  }

  void _paintNavigation(Canvas canvas) {
    final outline = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = 1.4;
    final fill = Paint()..color = color.withValues(alpha: color.a * t);
    final shape = Path()..fillType = PathFillType.evenOdd;
    final lift = math.sin(math.pi * t);
    switch (kind) {
      case _Kind.contacts:
        shape
          ..addOval(
            Rect.fromCircle(center: Offset(0, -5 - lift * 1.4), radius: 3.85),
          )
          ..moveTo(-8, 8)
          ..cubicTo(-8, -.5, 8, -.5, 8, 8)
          ..quadraticBezierTo(8, 9, 6, 9)
          ..lineTo(-6, 9)
          ..quadraticBezierTo(-8, 9, -8, 8)
          ..close();
      case _Kind.chats:
        canvas.translate(0, -.8 * lift);
        shape
          ..moveTo(-6.7, 5.1)
          ..cubicTo(-12.7, -.8, -8.1, -8.6, 0, -8.6)
          ..cubicTo(5.7, -8.6, 9.6, -5, 9.6, -.4)
          ..cubicTo(9.6, 5.1, 3.8, 9.3, -2.9, 7.4)
          ..quadraticBezierTo(-5, 9, -9, 9)
          ..quadraticBezierTo(-7, 7, -6.7, 5.1)
          ..close();
        canvas.drawPath(shape, outline);
        for (var i = 0; i < 3; i++) {
          final phase = (t * 1.6 - i * .3).clamp(0.0, 1.0);
          final center = Offset(
            3.9 * (i - 1),
            -.35 - math.sin(math.pi * phase) * 1.6,
          );
          shape.addOval(Rect.fromCircle(center: center, radius: 1.05));
        }
        // Keep the three dots as cutouts when the bubble fills.
        canvas.drawPath(shape, fill);
        return;
      case _Kind.settings:
        canvas.rotate(math.pi * t / 4);
        // Rounded shoulders between the eight teeth.
        for (var i = 0; i < 8; i++) {
          final angle = i * math.pi / 4;
          Offset point(double delta, double radius) =>
              Offset.fromDirection(angle + delta, radius);
          final start = point(-math.pi / 8, 7.5);
          if (i == 0) shape.moveTo(start.dx, start.dy);
          for (final (delta, radius) in [
            (-.25, 7.6),
            (-.14, 9.8),
            (.14, 9.8),
            (.25, 7.6),
            (math.pi / 8, 7.5),
          ]) {
            final p = point(delta, radius);
            shape.lineTo(p.dx, p.dy);
          }
        }
        shape
          ..close()
          ..addOval(Rect.fromCircle(center: Offset.zero, radius: 3.4));
      default:
        return;
    }
    canvas.drawPath(shape, fill);
    canvas.drawPath(shape, outline);
  }

  @override
  bool shouldRepaint(_Glyph old) =>
      old.kind != kind || old.t != t || old.color != color;
}
