import 'package:ui_kit/gallery.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';

final class SpaceRadiusElevationSection extends StatelessWidget {
  const SpaceRadiusElevationSection({super.key});

  @override
  Widget build(BuildContext context) {
    return ReferenceSection(
      number: '03',
      title: 'Space, radius & elevation',
      lead:
          'A 4px spatial rhythm, soft radii, and a restrained elevation model.',
      child: const _MeasurementCards(),
    );
  }
}

final class _MeasurementCards extends StatelessWidget {
  const _MeasurementCards();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final cards = <Widget>[
      const _SpacingCard(),
      const _RadiusCard(),
      const _ElevationCard(),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 880) {
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              for (var index = 0; index < cards.length; index += 1) ...[
                SizedBox(height: 292, child: cards[index]),
                if (index < cards.length - 1)
                  SizedBox(height: theme.spacing.sp4),
              ],
            ],
          );
        }

        return SizedBox(
          height: 292,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              for (var index = 0; index < cards.length; index += 1) ...[
                Expanded(child: cards[index]),
                if (index < cards.length - 1)
                  SizedBox(width: theme.spacing.sp4),
              ],
            ],
          ),
        );
      },
    );
  }
}

final class _MeasurementCard extends StatelessWidget {
  const _MeasurementCard({required this.title, required this.child});

  final String title;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colors.cream1,
        borderRadius: BorderRadius.circular(theme.radius.lg),
        border: Border.all(color: theme.colors.cream2),
        boxShadow: theme.elevation.shadow2,
      ),
      child: Padding(
        padding: EdgeInsets.all(theme.spacing.sp5),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
            Text(
              title,
              style: TextStyle(
                color: theme.colors.ink3,
                fontSize: 11,
                fontWeight: FontWeight.w700,
                letterSpacing: 1.54,
              ),
            ),
            SizedBox(height: theme.spacing.sp5),
            Expanded(child: child),
          ],
        ),
      ),
    );
  }
}

final class _SpacingCard extends StatelessWidget {
  const _SpacingCard();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return _MeasurementCard(
      title: 'SPACING · 4PX BASE',
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          _SpacingRow(label: 'sp-1 · 4', value: theme.spacing.sp1),
          _SpacingRow(label: 'sp-2 · 8', value: theme.spacing.sp2),
          _SpacingRow(label: 'sp-3 · 12', value: theme.spacing.sp3),
          _SpacingRow(label: 'sp-4 · 16', value: theme.spacing.sp4),
          _SpacingRow(label: 'sp-6 · 24', value: theme.spacing.sp6),
          _SpacingRow(label: 'sp-8 · 32', value: theme.spacing.sp8),
          _SpacingRow(label: 'sp-12 · 48', value: theme.spacing.sp12),
          _SpacingRow(label: 'sp-16 · 64', value: theme.spacing.sp16),
        ],
      ),
    );
  }
}

final class _SpacingRow extends StatelessWidget {
  const _SpacingRow({required this.label, required this.value});

  final String label;
  final double value;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Row(
      children: <Widget>[
        SizedBox(
          width: 76,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: AlignmentDirectional.centerStart,
            child: UiText.mono(label, color: theme.colors.ink2),
          ),
        ),
        Expanded(
          child: Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: value / theme.spacing.sp16,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: theme.colors.ai3.withValues(alpha: 0.24),
                  borderRadius: BorderRadius.circular(theme.radius.pill),
                ),
                child: const SizedBox(height: 8),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

final class _RadiusCard extends StatelessWidget {
  const _RadiusCard();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return _MeasurementCard(
      title: 'RADIUS',
      child: Align(
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: <Widget>[
            _RadiusSample(label: 'sm', radius: theme.radius.sm),
            _RadiusSample(label: 'md', radius: theme.radius.md),
            _RadiusSample(label: 'lg', radius: theme.radius.lg),
            _RadiusSample(label: 'xl', radius: theme.radius.xl),
          ],
        ),
      ),
    );
  }
}

final class _RadiusSample extends StatelessWidget {
  const _RadiusSample({required this.label, required this.radius});

  final String label;
  final double radius;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colors.aiTint,
            borderRadius: BorderRadius.circular(radius),
            border: Border.all(color: theme.colors.ai3),
          ),
          child: const SizedBox.square(dimension: 44),
        ),
        SizedBox(height: theme.spacing.sp3),
        UiText.mono(label, color: theme.colors.ink2),
      ],
    );
  }
}

final class _ElevationCard extends StatelessWidget {
  const _ElevationCard();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return _MeasurementCard(
      title: 'ELEVATION',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Row(
            children: <Widget>[
              _ElevationSample(label: 'sh-1', shadows: theme.elevation.shadow1),
              SizedBox(width: theme.spacing.sp5),
              _ElevationSample(label: 'sh-2', shadows: theme.elevation.shadow2),
            ],
          ),
          SizedBox(height: theme.spacing.sp6),
          _ElevationSample(label: 'sh-3', shadows: theme.elevation.shadow3),
        ],
      ),
    );
  }
}

final class _ElevationSample extends StatelessWidget {
  const _ElevationSample({required this.label, required this.shadows});

  final String label;
  final List<BoxShadow> shadows;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        DecoratedBox(
          decoration: BoxDecoration(
            color: theme.colors.cream1,
            borderRadius: BorderRadius.circular(theme.radius.md),
            border: Border.all(color: theme.colors.cream2),
            boxShadow: shadows,
          ),
          child: const SizedBox(width: 82, height: 46),
        ),
        SizedBox(height: theme.spacing.sp3),
        UiText.mono(label, color: theme.colors.ink2),
      ],
    );
  }
}
