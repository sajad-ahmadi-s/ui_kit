import 'package:ui_kit/gallery.dart';
import 'package:ui_kit/ui_kit.dart';
import 'package:material_ui/material_ui.dart';

import '../reference_primitives/reference_demo_tile.dart';
import '../reference_primitives/reference_subsection.dart';

final class ComponentsSection extends StatefulWidget {
  const ComponentsSection({super.key});

  @override
  State<ComponentsSection> createState() {
    return _ComponentsSectionState();
  }
}

final class _ComponentsSectionState extends State<ComponentsSection> {
  static const List<String> _ownerOptions = <String>[
    'Sam Rivera',
    'Mia Chen',
    'Ada Okafor',
    'Ravi Patel',
  ];

  String _segmentValue = 'day';
  bool _checkboxValue = true;
  String _radioValue = 'private';
  bool _toggleValue = true;
  int _stepperValue = 2;
  int _currentPage = 2;
  int _ownerIndex = 0;
  int _modalRevealVersion = 0;
  String _feedbackTabValue = 'overview';
  String? _expandedAccordionItem = 'theming';
  late final TextEditingController _searchController;
  late final TextEditingController _noteController;
  late final ValueNotifier<double> _sliderProgress;

  String get _selectedOwner => _ownerOptions[_ownerIndex];

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController(text: 'Mobile');
    _noteController = TextEditingController();
    _sliderProgress = ValueNotifier<double>(0.6);
  }

  @override
  void dispose() {
    _searchController.dispose();
    _noteController.dispose();
    _sliderProgress.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return ReferenceSection(
      number: '04',
      title: isRtl ? 'مؤلفه‌ها' : 'Components',
      lead: isRtl ? 'کتابخانه کامل مؤلفه‌ها؛ هر بخش با تم فعال هماهنگ می‌شود.' : 'The full library. Every element re-tints with the active theme — try a dark one.',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          _ActionsComponents(
            segmentValue: _segmentValue,
            onSegmentChanged: _setSegmentValue,
          ),
          SizedBox(height: theme.spacing.sp8),
          const _StatusComponents(),
          SizedBox(height: theme.spacing.sp8),
          _FormComponents(
            checkboxValue: _checkboxValue,
            onCheckboxChanged: _setCheckboxValue,
            radioValue: _radioValue,
            onRadioChanged: _setRadioValue,
            toggleValue: _toggleValue,
            onToggleChanged: _setToggleValue,
            stepperValue: _stepperValue,
            onStepperChanged: _setStepperValue,
            selectValue: _selectedOwner,
            onSelectChanged: _setOwner,
            ownerOptions: _ownerOptions,
            searchController: _searchController,
            noteController: _noteController,
            sliderProgress: _sliderProgress,
          ),
          SizedBox(height: theme.spacing.sp8),
          _DataDisplayComponents(
            currentPage: _currentPage,
            onPageChanged: _setCurrentPage,
            sliderProgress: _sliderProgress,
          ),
          SizedBox(height: theme.spacing.sp8),
          _FeedbackNavigationComponents(
            selectedTabValue: _feedbackTabValue,
            onTabChanged: _setFeedbackTabValue,
            expandedAccordionItem: _expandedAccordionItem,
            onAccordionChanged: _setExpandedAccordionItem,
            onOpenModal: _openModalPreview,
          ),
        ],
      ),
    );
  }

  void _setSegmentValue(String value) {
    setState(() {
      _segmentValue = value;
    });
  }

  void _setCheckboxValue(bool value) {
    setState(() {
      _checkboxValue = value;
    });
  }

  void _setRadioValue(String value) {
    setState(() {
      _radioValue = value;
    });
  }

  void _setToggleValue(bool value) {
    setState(() {
      _toggleValue = value;
    });
  }

  void _setStepperValue(int value) {
    setState(() {
      _stepperValue = value;
    });
  }

  void _setFeedbackTabValue(String value) {
    setState(() {
      _feedbackTabValue = value;
    });
  }

  void _setExpandedAccordionItem(String? value) {
    setState(() {
      _expandedAccordionItem = value;
    });
  }

  void _setCurrentPage(int value) {
    if (value < 1 || value > 4) {
      return;
    }
    setState(() {
      _currentPage = value;
    });
  }

  void _setOwner(String owner) {
    final index = _ownerOptions.indexOf(owner);
    if (index == -1) {
      return;
    }
    setState(() {
      _ownerIndex = index;
    });
  }

  Future<void> _openModalPreview() async {
    final themeData = UiTheme.of(context);
    _modalRevealVersion += 1;

    await showDialog<void>(
      context: context,
      barrierColor: Colors.transparent,
      builder: (dialogContext) {
        return UiTheme(
          data: themeData,
          child: UiRevealMotion(
            key: ValueKey<int>(_modalRevealVersion),
            child: UiDialogShell(
              title: 'Schedule preview',
              message: 'Review the team schedule before sharing it.',
              onClose: () => Navigator.of(dialogContext).pop(),
              content: const Text(
                'Everyone on the team will see the updated schedule.',
              ),
              actions: <Widget>[
                UiAction.secondary(
                  label: 'Close',
                  onPressed: () => Navigator.of(dialogContext).pop(),
                ),
                UiAction.primary(
                  label: 'Continue',
                  onPressed: () => Navigator.of(dialogContext).pop(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

final class _ActionsComponents extends StatelessWidget {
  const _ActionsComponents({
    required this.segmentValue,
    required this.onSegmentChanged,
  });

  final String segmentValue;
  final ValueChanged<String> onSegmentChanged;

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return ReferenceSubsection(
      label: isRtl ? 'کنش‌ها' : 'Actions',
      child: ReferenceGrid(
        minItemWidth: 340,
        equalHeightsPerRow: true,
        children: <Widget>[
          ReferenceDemoTile(
            label: 'Button — variants',
            child: _ReferenceWrap(
              children: <Widget>[
                UiAction.primary(label: 'Primary', onPressed: () {}),
                UiAction.secondary(label: 'Secondary', onPressed: () {}),
                UiAction.quiet(label: 'Ghost', onPressed: () {}),
              ],
            ),
          ),
          ReferenceDemoTile(
            label: 'Button — gold / danger / loading',
            child: _ReferenceWrap(
              children: <Widget>[
                UiAction.gold(label: 'In progress', onPressed: () {}),
                UiAction.danger(
                  label: 'Delete',
                  leadingIcon: UiIconKind.trash,
                  onPressed: () {},
                ),
                UiAction.primary(
                  label: 'Saving',
                  isLoading: true,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          ReferenceDemoTile(
            label: 'Button — sizes & icons',
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                _ReferenceWrap(
                  children: <Widget>[
                    UiAction.primary(
                      label: 'Small',
                      size: UiActionSize.small,
                      leadingIcon: UiIconKind.plus,
                      onPressed: () {},
                    ),
                    UiAction.primary(
                      label: 'Medium',
                      trailingIcon: UiIconKind.right,
                      onPressed: () {},
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                UiAction.primary(
                  label: 'Large',
                  size: UiActionSize.large,
                  isLoading: true,
                  onPressed: () {},
                ),
              ],
            ),
          ),
          ReferenceDemoTile(
            label: 'IconButton',
            child: _ReferenceWrap(
              children: <Widget>[
                UiIconButton(icon: UiIconKind.bell, onPressed: _noop),
                UiIconButton(icon: UiIconKind.search, onPressed: _noop),
                UiIconButton(
                  icon: UiIconKind.cog,
                  active: true,
                  onPressed: _noop,
                ),
              ],
            ),
          ),
          ReferenceDemoTile(
            label: 'Press interaction',
            child: _ReferenceWrap(
              children: <Widget>[
                const _PressableControlDemo(),
                const _PressableSurfaceDemo(),
                UiAction.secondary(label: 'Action', onPressed: _noop),
                UiIconButton(
                  icon: UiIconKind.search,
                  tooltip: 'Search',
                  onPressed: _noop,
                ),
              ],
            ),
          ),
          ReferenceDemoTile(
            label: isRtl ? 'انتخاب چندبخشی' : 'Segmented',
            child: UiSegmentedChoice(
              value: segmentValue,
              options: <UiSegmentedChoiceOption>[
                UiSegmentedChoiceOption(
                  value: 'day',
                  label: isRtl ? 'روز' : 'Day',
                ),
                UiSegmentedChoiceOption(
                  value: 'week',
                  label: isRtl ? 'هفته' : 'Week',
                ),
                UiSegmentedChoiceOption(
                  value: 'month',
                  label: isRtl ? 'ماه' : 'Month',
                ),
              ],
              onChanged: onSegmentChanged,
            ),
          ),
        ],
      ),
    );
  }
}

final class _PressableControlDemo extends StatelessWidget {
  const _PressableControlDemo();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return UiPressable(
      onTap: _noop,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colors.sage0,
          borderRadius: BorderRadius.circular(theme.radius.pill),
          boxShadow: theme.elevation.button,
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
          child: UiText.small('Control', color: const Color(0xFFFFFFFF)),
        ),
      ),
    );
  }
}

final class _PressableSurfaceDemo extends StatelessWidget {
  const _PressableSurfaceDemo();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return UiPressable(
      variant: UiPressableVariant.surface,
      onTap: _noop,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: theme.colors.cream1,
          borderRadius: BorderRadius.circular(theme.radius.md),
          border: Border.all(color: theme.colors.cream2),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              UiIcon(kind: UiIconKind.grid, size: 15, color: theme.colors.ai3),
              const SizedBox(width: 8),
              UiText.small('Surface', color: theme.colors.ink1),
            ],
          ),
        ),
      ),
    );
  }
}

final class _StatusComponents extends StatelessWidget {
  const _StatusComponents();

  @override
  Widget build(BuildContext context) {
    return ReferenceSubsection(
      label: 'Status & badges',
      child: ReferenceGrid(
        minItemWidth: 340,
        equalHeightsPerRow: true,
        children: <Widget>[
          const ReferenceDemoTile(
            label: 'Pill — tones',
            child: _ReferenceWrap(
              children: <Widget>[
                UiPill(label: 'Approved', tone: UiPillTone.success, dot: true),
                UiPill(label: 'Pending', tone: UiPillTone.gold, dot: true),
                UiPill(label: 'Delayed', tone: UiPillTone.warning, dot: true),
              ],
            ),
          ),
          const ReferenceDemoTile(
            label: 'Pill — info / ai / neutral',
            child: _ReferenceWrap(
              children: <Widget>[
                UiPill(label: 'Info', tone: UiPillTone.info),
                UiPill(label: 'In review', tone: UiPillTone.ai, dot: true),
                UiPill(label: 'Neutral', tone: UiPillTone.neutral),
              ],
            ),
          ),
          const ReferenceDemoTile(
            label: 'CountBadge',
            child: _ReferenceWrap(
              children: <Widget>[
                UiCountBadge(label: '8', tone: UiCountBadgeTone.ai),
                UiCountBadge(label: '3', tone: UiCountBadgeTone.danger),
                UiCountBadge(label: '12'),
              ],
            ),
          ),
          ReferenceDemoTile(
            label: 'Tag (removable)',
            child: _ReferenceWrap(
              children: <Widget>[
                UiTag(label: 'Design', onRemove: _noop),
                UiTag(label: 'New project', onRemove: _noop),
              ],
            ),
          ),
          const ReferenceDemoTile(
            label: 'Avatar / group',
            child: _AvatarGroupPreview(),
          ),
        ],
      ),
    );
  }
}

final class _FormComponents extends StatelessWidget {
  const _FormComponents({
    required this.checkboxValue,
    required this.onCheckboxChanged,
    required this.radioValue,
    required this.onRadioChanged,
    required this.toggleValue,
    required this.onToggleChanged,
    required this.stepperValue,
    required this.onStepperChanged,
    required this.selectValue,
    required this.onSelectChanged,
    required this.ownerOptions,
    required this.searchController,
    required this.noteController,
    required this.sliderProgress,
  });

  final bool checkboxValue;
  final ValueChanged<bool> onCheckboxChanged;
  final String radioValue;
  final ValueChanged<String> onRadioChanged;
  final bool toggleValue;
  final ValueChanged<bool> onToggleChanged;
  final int stepperValue;
  final ValueChanged<int> onStepperChanged;
  final String selectValue;
  final ValueChanged<String> onSelectChanged;
  final List<String> ownerOptions;
  final TextEditingController searchController;
  final TextEditingController noteController;
  final ValueNotifier<double> sliderProgress;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return ReferenceSubsection(
      label: 'Forms',
      child: ReferenceGrid(
        minItemWidth: 340,
        equalHeightsPerRow: true,
        children: <Widget>[
          const ReferenceDemoTile(
            label: 'SearchField',
            minPreviewHeight: 78,
            child: UiSearchField(),
          ),
          ReferenceDemoTile(
            label: 'SearchField — clear',
            minPreviewHeight: 78,
            child: UiSearchField(controller: searchController, onClear: _noop),
          ),
          const ReferenceDemoTile(
            label: 'SearchField — disabled',
            minPreviewHeight: 78,
            child: UiSearchField(
              enabled: false,
              placeholder: 'Search unavailable',
            ),
          ),
          const ReferenceDemoTile(
            label: 'Input',
            minPreviewHeight: 86,
            child: UiTextEntry(
              label: 'Project',
              placeholder: 'Project name',
              initialValue: 'New website',
              leadingIcon: UiIconKind.search,
            ),
          ),
          const ReferenceDemoTile(
            label: 'Secure input',
            minPreviewHeight: 86,
            child: UiPasswordEntry(
              label: 'Password',
              showPasswordLabel: 'Show password',
              hidePasswordLabel: 'Hide password',
              placeholder: 'Password',
              initialValue: 'secure-password',
              leadingIcon: UiIconKind.lock,
            ),
          ),
          ReferenceDemoTile(
            label: 'Select',
            minPreviewHeight: 86,
            child: UiSelect(
              label: 'Owner',
              value: selectValue,
              options: <UiSelectOption>[
                for (final option in ownerOptions)
                  UiSelectOption(value: option, label: option),
              ],
              onChanged: onSelectChanged,
            ),
          ),
          ReferenceDemoTile(
            label: 'Textarea',
            minPreviewHeight: 110,
            child: UiTextArea(
              label: 'Note',
              placeholder: 'Add a note...',
              controller: noteController,
              minLines: 3,
              maxLines: 3,
            ),
          ),
          ReferenceDemoTile(
            label: 'Toggle / Checkbox / Radio',
            minPreviewHeight: 108,
            child: Wrap(
              spacing: theme.spacing.sp4,
              runSpacing: theme.spacing.sp3,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: <Widget>[
                UiToggle(
                  value: toggleValue,
                  label: 'Live',
                  onChanged: onToggleChanged,
                ),
                UiCheckbox(
                  checked: checkboxValue,
                  label: 'Approved',
                  onChanged: onCheckboxChanged,
                ),
                UiRadio(
                  selected: radioValue == 'private',
                  label: 'Private',
                  onPressed: () => onRadioChanged('private'),
                ),
                UiRadio(
                  selected: radioValue == 'public',
                  label: 'Public',
                  onPressed: () => onRadioChanged('public'),
                ),
              ],
            ),
          ),
          ReferenceDemoTile(
            label: 'Slider',
            minPreviewHeight: 78,
            child: _SliderPreview(progress: sliderProgress),
          ),
          ReferenceDemoTile(
            label: 'Stepper',
            minPreviewHeight: 78,
            child: UiStepper(
              value: stepperValue,
              min: 0,
              max: 8,
              onChanged: onStepperChanged,
            ),
          ),
        ],
      ),
    );
  }
}

final class _SliderPreview extends StatelessWidget {
  const _SliderPreview({required this.progress});

  final ValueNotifier<double> progress;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<double>(
      valueListenable: progress,
      builder: (context, value, _) {
        return UiSlider(
          value: value,
          onChanged: (nextValue) {
            progress.value = nextValue;
          },
        );
      },
    );
  }
}

final class _DataDisplayComponents extends StatelessWidget {
  const _DataDisplayComponents({
    required this.currentPage,
    required this.onPageChanged,
    required this.sliderProgress,
  });

  final int currentPage;
  final ValueChanged<int> onPageChanged;
  final ValueNotifier<double> sliderProgress;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return ReferenceSubsection(
      label: 'Data display',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ReferenceGrid(
            minItemWidth: 340,
            equalHeightsPerRow: true,
            children: <Widget>[
              const ReferenceDemoTile(
                label: 'StatCard',
                minPreviewHeight: 150,
                child: UiStatCard(
                  label: 'SALES TODAY',
                  value: '\$8,500',
                  delta: '12% vs last week',
                  deltaUp: true,
                  icon: UiIconKind.dollar,
                ),
              ),
              ReferenceDemoTile(
                label: 'Ring / ProgressBar',
                minPreviewHeight: 150,
                child: _RingProgressTile(progress: sliderProgress),
              ),
              const ReferenceDemoTile(
                label: 'ListItem',
                child: UiListItem(
                  icon: UiIconKind.team,
                  title: 'New website',
                  subtitle: '9:00 AM · Mia Chen',
                  trailing: UiPill(
                    label: 'Approved',
                    tone: UiPillTone.success,
                    dot: true,
                  ),
                ),
              ),
              const ReferenceDemoTile(
                label: 'SectionHeader — title',
                child: UiSectionHeader(title: 'Upcoming'),
              ),
              const ReferenceDemoTile(
                label: 'SectionHeader — subtitle',
                child: UiSectionHeader(
                  title: 'Needs attention',
                  subtitle: 'Compact section copy for list group context.',
                ),
              ),
              ReferenceDemoTile(
                label: 'SectionHeader — action',
                child: UiSectionHeader(
                  title: 'Projects',
                  trailing: UiAction.quiet(
                    label: 'View all',
                    trailingIcon: UiIconKind.right,
                    onPressed: _noop,
                  ),
                ),
              ),
              const ReferenceDemoTile(
                label: 'KeyValue',
                child: _KeyValuePreview(),
              ),
              ReferenceDemoTile(
                label: 'Pagination',
                child: UiPagination(
                  currentPage: currentPage,
                  totalPages: 4,
                  onPageChanged: onPageChanged,
                ),
              ),
              const ReferenceDemoTile(
                label: 'Spinner / Skeleton',
                child: _SpinnerSkeletonPreview(),
              ),
            ],
          ),
          SizedBox(height: theme.spacing.sp4),
          ReferenceDemoTile(
            label: 'Table',
            minPreviewHeight: 0,
            child: LayoutBuilder(
              builder: (context, constraints) {
                final maxWidth = constraints.maxWidth.isFinite
                    ? constraints.maxWidth
                    : 700.0;
                final tableWidth = maxWidth < 700 ? 700.0 : maxWidth;

                return SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: SizedBox(
                    width: tableWidth,
                    child: const UiTable(
                      columnLabels: <String>[
                        'PROJECT',
                        'TIME',
                        'OWNER',
                        'STATUS',
                      ],
                      columnFlexes: <int>[3, 2, 2, 2],
                      columnAlignments: <AlignmentGeometry>[
                        Alignment.centerLeft,
                        Alignment.centerLeft,
                        Alignment.centerLeft,
                        Alignment.centerRight,
                      ],
                      rows: <List<Widget>>[
                        <Widget>[
                          Text('New website'),
                          Text('9:00 AM'),
                          Text('Mia Chen'),
                          UiStatusLabel(
                            label: 'Approved',
                            tone: UiStatusLabelTone.success,
                            showDot: true,
                          ),
                        ],
                        <Widget>[
                          Text('Mobile app'),
                          Text('9:30 AM'),
                          Text('Sam Rivera'),
                          UiStatusLabel(
                            label: 'Pending',
                            tone: UiStatusLabelTone.gold,
                            showDot: true,
                          ),
                        ],
                        <Widget>[
                          Text('Style guide'),
                          Text('10:15 AM'),
                          Text('Ada Okafor'),
                          UiStatusLabel(
                            label: 'Delayed',
                            tone: UiStatusLabelTone.warning,
                            showDot: true,
                          ),
                        ],
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

final class _FeedbackNavigationComponents extends StatelessWidget {
  const _FeedbackNavigationComponents({
    required this.selectedTabValue,
    required this.onTabChanged,
    required this.expandedAccordionItem,
    required this.onAccordionChanged,
    required this.onOpenModal,
  });

  final String selectedTabValue;
  final ValueChanged<String> onTabChanged;
  final String? expandedAccordionItem;
  final ValueChanged<String?> onAccordionChanged;
  final VoidCallback onOpenModal;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return ReferenceSubsection(
      label: 'Feedback & navigation',
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          ReferenceGrid(
            minItemWidth: 340,
            equalHeightsPerRow: true,
            children: <Widget>[
              const ReferenceDemoTile(
                label: 'Banner — ai / warning',
                minPreviewHeight: 170,
                child: _BannerPreviewStack(),
              ),
              ReferenceDemoTile(
                label: 'Toast',
                child: FittedBox(
                  alignment: Alignment.centerLeft,
                  fit: BoxFit.scaleDown,
                  child: UiToastShell(
                    title: 'Project shared',
                    subtitle: 'Shared with Alex Morgan',
                    onClose: () {},
                  ),
                ),
              ),
              ReferenceDemoTile(
                label: 'Tooltip / EmptyState',
                minPreviewHeight: 188,
                child: const _TooltipEmptyStatePreview(),
              ),
              ReferenceDemoTile(
                label: 'Open a Modal',
                child: UiAction.primary(
                  label: 'Open modal',
                  onPressed: onOpenModal,
                ),
              ),
              const ReferenceDemoTile(
                label: 'BottomSheet — default shell',
                minPreviewHeight: 420,
                child: _BottomSheetDefaultPreview(),
              ),
              const ReferenceDemoTile(
                label: 'BottomSheet — content only',
                minPreviewHeight: 210,
                child: _BottomSheetCompactPreview(),
              ),
            ],
          ),
          SizedBox(height: theme.spacing.sp4),
          ReferenceDemoTile(
            label: 'Tabs',
            minPreviewHeight: 72,
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: UiTabs(
                value: selectedTabValue,
                tabs: const <UiTabItem>[
                  UiTabItem(value: 'overview', label: 'Overview'),
                  UiTabItem(value: 'today', label: 'Today', count: '22'),
                  UiTabItem(value: 'flagged', label: 'Flagged', count: '2'),
                ],
                onChanged: onTabChanged,
              ),
            ),
          ),
          SizedBox(height: theme.spacing.sp4),
          ReferenceDemoTile(
            label: 'Accordion',
            minPreviewHeight: 170,
            child: _AccordionPreview(
              expandedItem: expandedAccordionItem,
              onChanged: onAccordionChanged,
            ),
          ),
        ],
      ),
    );
  }
}

final class _BottomSheetDefaultPreview extends StatelessWidget {
  const _BottomSheetDefaultPreview();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return SizedBox(
      height: 380,
      width: double.infinity,
      child: UiBottomSheet(
        title: 'Sheet title',
        subtitle: 'Visual shell only; the host owns presentation.',
        leading: UiIcon(
          kind: UiIconKind.calendar,
          size: 18,
          color: theme.colors.ai3,
        ),
        maxHeightFactor: 1,
        footer: Align(
          alignment: Alignment.centerRight,
          child: UiAction.primary(label: 'Done', onPressed: _noop),
        ),
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              const UiListItem(
                title: 'Review content',
                subtitle: 'Any app-owned child can render here.',
                icon: UiIconKind.doc,
              ),
              SizedBox(height: theme.spacing.sp3),
              const UiListItem(
                title: 'Footer slot',
                subtitle: 'Actions stay caller-defined.',
                icon: UiIconKind.checkCircle,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class _BottomSheetCompactPreview extends StatelessWidget {
  const _BottomSheetCompactPreview();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 170,
      width: double.infinity,
      child: UiBottomSheet(
        showHandle: false,
        maxHeightFactor: 1,
        child: Text('Content-only sheet shell for compact compositions.'),
      ),
    );
  }
}

final class _ReferenceWrap extends StatelessWidget {
  const _ReferenceWrap({required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Wrap(
      spacing: theme.spacing.sp3,
      runSpacing: theme.spacing.sp3,
      crossAxisAlignment: WrapCrossAlignment.center,
      children: children,
    );
  }
}

void _noop() {}

final class _AvatarGroupPreview extends StatelessWidget {
  const _AvatarGroupPreview();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const UiAvatar(name: 'Sam Carter', size: 32, color: Color(0xFF35373C)),
        const SizedBox(width: 16),
        const UiAvatar(name: 'Dana Noor', size: 32, color: Color(0xFF8B82A8)),
        const SizedBox(width: 16),
        UiAvatarGroup(
          people: const <UiAvatarPerson>[
            UiAvatarPerson(name: 'Avery Brooks', color: Color(0xFF5F8E88)),
            UiAvatarPerson(name: 'Chris Diaz', color: Color(0xFF8A6556)),
            UiAvatarPerson(name: 'Evan Ford', color: Color(0xFF4D6988)),
            UiAvatarPerson(name: 'Gia Hall', color: Color(0xFF7C7751)),
            UiAvatarPerson(name: 'Iris Jones', color: Color(0xFF8A7C65)),
          ],
          size: 32,
          max: 4,
        ),
      ],
    );
  }
}

final class _RingProgressTile extends StatelessWidget {
  const _RingProgressTile({required this.progress});

  final ValueNotifier<double> progress;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return ValueListenableBuilder<double>(
      valueListenable: progress,
      builder: (context, value, _) {
        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: <Widget>[
            UiProgressRing(value: value),
            SizedBox(width: theme.spacing.sp4),
            Flexible(
              child: UiProgressBar(value: value, width: 170, gradient: true),
            ),
          ],
        );
      },
    );
  }
}

final class _KeyValuePreview extends StatelessWidget {
  const _KeyValuePreview();

  @override
  Widget build(BuildContext context) {
    return const UiKeyValueList(
      rows: <UiKeyValueRow>[
        UiKeyValueRow(label: 'Project', value: 'Website refresh'),
        UiKeyValueRow(label: 'Budget', value: '\$975'),
      ],
    );
  }
}

final class _SpinnerSkeletonPreview extends StatelessWidget {
  const _SpinnerSkeletonPreview();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const UiLoadingIndicator(size: 18),
        SizedBox(height: theme.spacing.sp3),
        UiSkeletonGroup(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const UiSkeleton(width: 180, height: 12),
              SizedBox(height: theme.spacing.sp2),
              const UiSkeleton(width: 130, height: 12),
            ],
          ),
        ),
      ],
    );
  }
}

final class _BannerPreviewStack extends StatelessWidget {
  const _BannerPreviewStack();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        const UiInlineMessage(
          title: '6 drafts are ready',
          message: 'Review the changes before publishing.',
          tone: UiFeedbackTone.ai,
        ),
        SizedBox(height: theme.spacing.sp2 + 2),
        const UiInlineMessage(
          title: '2 tasks need attention.',
          tone: UiFeedbackTone.warning,
        ),
      ],
    );
  }
}

final class _TooltipEmptyStatePreview extends StatelessWidget {
  const _TooltipEmptyStatePreview();

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        UiTooltip(
          message: 'Quick status preview',
          child: UiAction.secondary(label: 'Hover me', onPressed: () {}),
        ),
        SizedBox(height: theme.spacing.sp3),
        const UiEmptyState(
          title: 'No flagged items',
          subtitle: 'The section is ready when new rows arrive.',
        ),
      ],
    );
  }
}

final class _AccordionPreview extends StatelessWidget {
  const _AccordionPreview({
    required this.expandedItem,
    required this.onChanged,
  });

  final String? expandedItem;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);
    final firstExpanded = expandedItem == _AccordionItemId.theming;
    final secondExpanded = expandedItem == _AccordionItemId.page;

    return DecoratedBox(
      decoration: BoxDecoration(
        color: theme.colors.cream1,
        borderRadius: BorderRadius.circular(theme.radius.lg),
        border: Border.all(color: theme.colors.cream2),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(theme.radius.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            UiDisclosureShell(
              title: 'How does theming work?',
              expanded: firstExpanded,
              decorated: false,
              onChanged: (value) {
                onChanged(value ? _AccordionItemId.theming : null);
              },
              child: const Text(
                'Widgets read their colors from UiTheme.of(context) and update when the theme changes.',
              ),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                border: Border(top: BorderSide(color: theme.colors.cream2)),
              ),
              child: UiDisclosureShell(
                title: 'How do I add a page?',
                expanded: secondExpanded,
                decorated: false,
                onChanged: (value) {
                  onChanged(value ? _AccordionItemId.page : null);
                },
                child: const Text(
                  'Add a section widget in example/lib/src/sections, then register it in the reference app layout.',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

abstract final class _AccordionItemId {
  static const String theming = 'theming';
  static const String page = 'page';
}
