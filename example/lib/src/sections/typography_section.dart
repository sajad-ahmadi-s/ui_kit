import 'package:ui_kit/gallery.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:flutter/widgets.dart';

final class TypographySection extends StatelessWidget {
  const TypographySection({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return ReferenceSection(
      number: '02',
      title: 'Typography',
      lead: 'Inter Tight for display, the system stack for body, JetBrains Mono for data and labels.',
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colors.cream1,
          borderRadius: BorderRadius.circular(theme.radius.lg),
          border: Border.all(color: theme.colors.cream2),
          boxShadow: theme.elevation.shadow2,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: theme.spacing.sp6,
            vertical: theme.spacing.sp3,
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              _TypographySpecimenRow(
                label: 'Display',
                meta: '64px · 600',
                child: _DisplaySpecimen(),
              ),
              _TypographySpecimenRow(
                label: 'H1',
                meta: '42px · 600',
                child: _H1Specimen(),
              ),
              _TypographySpecimenRow(
                label: 'H2',
                meta: '26px · 600',
                child: UiText.h2('Background, running quietly'),
              ),
              _TypographySpecimenRow(
                label: 'H3',
                meta: '22px · 600',
                child: UiText.h3('Project overview'),
              ),
              _TypographySpecimenRow(
                label: 'Lead',
                meta: '16px · 400',
                child: _LeadSpecimen(),
              ),
              _TypographySpecimenRow(
                label: 'Body',
                meta: '14px · 400',
                child: UiText.body('Read, edit where needed, then submit.'),
              ),
              _TypographySpecimenRow(
                label: 'Small',
                meta: '13px · 400',
                child: UiText.small('Secondary supporting copy and hints.'),
              ),
              _TypographySpecimenRow(
                label: 'Eyebrow / Mono',
                meta: '11px · caps',
                isLast: true,
                child: _EyebrowMonoSpecimen(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _TypographySpecimenRow extends StatelessWidget {
  const _TypographySpecimenRow({
    required this.label,
    required this.meta,
    required this.child,
    this.isLast = false,
  });

  final String label;
  final String meta;
  final Widget child;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return DecoratedBox(
      decoration: BoxDecoration(
        border: isLast
            ? null
            : Border(bottom: BorderSide(color: theme.colors.cream2)),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: theme.spacing.sp5),
        child: LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth < 620) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  _TypographySpecimenMeta(label: label, meta: meta),
                  SizedBox(height: theme.spacing.sp3),
                  child,
                ],
              );
            }

            return Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: <Widget>[
                SizedBox(
                  width: 168,
                  child: _TypographySpecimenMeta(label: label, meta: meta),
                ),
                SizedBox(width: theme.spacing.sp8),
                Expanded(child: child),
              ],
            );
          },
        ),
      ),
    );
  }
}

final class _TypographySpecimenMeta extends StatelessWidget {
  const _TypographySpecimenMeta({required this.label, required this.meta});

  final String label;
  final String meta;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        Text(
          label,
          style: TextStyle(
            color: theme.colors.ink0,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        SizedBox(height: theme.spacing.sp1),
        UiText.mono(meta, color: theme.colors.ink3),
      ],
    );
  }
}

final class _DisplaySpecimen extends StatelessWidget {
  const _DisplaySpecimen();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Text(
      '67%',
      style: TextStyle(
        color: theme.colors.ink0,
        fontFamily: UiTypography.interTightFontFamily,
        package: UiTypography.fontPackage,
        fontSize: 64,
        fontWeight: FontWeight.w600,
        height: 1,
        letterSpacing: 64 * theme.typography.trackingTightEm,
      ),
    );
  }
}

final class _H1Specimen extends StatelessWidget {
  const _H1Specimen();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Text(
      'Your team, your way.',
      style: TextStyle(
        color: theme.colors.ink0,
        fontFamily: UiTypography.interTightFontFamily,
        package: UiTypography.fontPackage,
        fontSize: 42,
        fontWeight: FontWeight.w600,
        letterSpacing: 42 * theme.typography.trackingTightEm,
      ),
    );
  }
}

final class _LeadSpecimen extends StatelessWidget {
  const _LeadSpecimen();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Text(
      'Your changes are saved automatically.',
      style: TextStyle(
        color: theme.colors.ink1,
        fontSize: theme.typography.lead,
        fontWeight: FontWeight.w400,
      ),
    );
  }
}

final class _EyebrowMonoSpecimen extends StatelessWidget {
  const _EyebrowMonoSpecimen();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Wrap(
      spacing: theme.spacing.sp5,
      runSpacing: theme.spacing.sp2,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: <Widget>[
        UiText.eyebrow('Project progress', color: theme.colors.ink2),
        UiText.mono('DAY 09 OF 14 · 64%', color: theme.colors.ink1),
      ],
    );
  }
}
