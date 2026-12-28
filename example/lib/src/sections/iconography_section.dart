import 'package:ui_kit/gallery.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';

import '../reference_primitives/reference_subsection.dart';

final class IconographySection extends StatelessWidget {
  const IconographySection({super.key});

  @override
  Widget build(BuildContext context) {
    return ReferenceSection(
      number: '05',
      title: 'Iconography',
      lead: 'Tap an animated icon to switch states. Tap again to reverse the motion.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ReferenceSubsection(
            label: 'Animated icons',
            child: ReferenceGrid(
              minItemWidth: 150,
              children: [
                _AnimatedTile(
                  'Menu',
                  'Close',
                  (v) => UiMenuCloseIcon(isOpen: v),
                ),
                _AnimatedTile(
                  'Add',
                  'Close',
                  (v) => UiPlusCloseIcon(isOpen: v),
                ),
                _AnimatedTile(
                  'Play',
                  'Pause',
                  (v) => UiPlayPauseIcon(isPlaying: v),
                ),
                _AnimatedTile(
                  'Search',
                  'Close',
                  (v) => UiSearchCloseIcon(isOpen: v),
                ),
                _AnimatedTile(
                  'Send',
                  'Stop',
                  (v) => UiSendStopIcon(isSending: v),
                ),
                _AnimatedTile(
                  'Arrow',
                  'Check',
                  (v) => UiArrowCheckIcon(confirmed: v),
                ),
                _AnimatedTile(
                  'Visible',
                  'Hidden',
                  (v) => UiEyeVisibilityIcon(isHidden: v),
                ),
                _AnimatedTile(
                  'Bookmark',
                  'Saved',
                  (v) => UiBookmarkIcon(isSaved: v),
                ),
                _AnimatedTile(
                  'Heart',
                  'Liked',
                  (v) => UiHeartIcon(isLiked: v),
                ),
                _AnimatedTile(
                  'Expand',
                  'Collapse',
                  (v) => UiChevronIcon(expanded: v),
                ),
              ],
            ),
          ),
          SizedBox(height: UiTheme.of(context).spacing.sp8),
          ReferenceSubsection(
            label: 'Static icons',
            child: ReferenceGrid(
              minItemWidth: 132,
              children: [
                for (final icon in UiIconKind.values)
                  _IconographyTile(icon: icon, label: _iconLabel(icon)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

final class _IconographyTile extends StatelessWidget {
  const _IconographyTile({required this.icon, required this.label});

  final UiIconKind icon;
  final String label;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colors.cream1,
        borderRadius: BorderRadius.circular(theme.radius.md),
        border: Border.all(color: theme.colors.cream2),
      ),
      child: Padding(
        padding: EdgeInsets.all(theme.spacing.sp4),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            SizedBox.square(
              dimension: 44,
              child: Center(
                child: UiIcon(
                  kind: icon,
                  size: 20,
                  stroke: 1.8,
                  color: theme.colors.ink1,
                ),
              ),
            ),
            SizedBox(height: theme.spacing.sp3),
            UiText.mono(
              label,
              color: theme.colors.ink2,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}

String _iconLabel(UiIconKind icon) {
  return switch (icon) {
    UiIconKind.checkCircle => 'check-circ',
    _ => icon.name.replaceAllMapped(
      _upperCaseLetterPattern,
      _upperCaseLetterToKebab,
    ),
  };
}

final _upperCaseLetterPattern = RegExp('[A-Z]');

String _upperCaseLetterToKebab(Match match) {
  return '-${match.group(0)!.toLowerCase()}';
}

final class _AnimatedTile extends StatefulWidget {
  const _AnimatedTile(this.start, this.end, this.icon);

  final String start;
  final String end;
  final Widget Function(bool) icon;

  @override
  State<_AnimatedTile> createState() => _AnimatedTileState();
}

final class _AnimatedTileState extends State<_AnimatedTile> {
  bool active = false;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final colors = theme.colors;
    final radius = BorderRadius.circular(theme.radius.md);
    final label = '${widget.start} / ${widget.end}';
    return Semantics(
      toggled: active,
      child: UiPressable(
        variant: UiPressableVariant.surface,
        borderRadius: radius,
        semanticLabel: label,
        onTap: () => setState(() => active = !active),
        child: ExcludeSemantics(
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: active ? colors.aiTint : colors.cream1,
              borderRadius: radius,
              border: Border.all(
                color: active ? colors.primary : colors.cream2,
              ),
            ),
            child: Padding(
              padding: EdgeInsets.symmetric(vertical: theme.spacing.sp5),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconTheme(
                    data: IconThemeData(
                      size: 32,
                      color: active ? colors.primary : colors.ink0,
                    ),
                    child: widget.icon(active),
                  ),
                  SizedBox(height: theme.spacing.sp3),
                  UiText.caption(label, color: colors.ink1),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
