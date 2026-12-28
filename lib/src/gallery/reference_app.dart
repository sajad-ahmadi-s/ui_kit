import 'package:material_ui/material_ui.dart';
import 'package:ui_kit/ui_kit.dart';

import 'reference_shell/reference_footer.dart';
import 'reference_shell/reference_hero.dart';
import 'reference_shell/reference_top_bar.dart';
import 'reference_theme_controller.dart';
import 'sections/themes_section.dart';

final class ReferenceApp extends StatefulWidget {
  const ReferenceApp({
    super.key,
    required this.title,
    this.brand,
    this.rtlBrand,
    required this.description,
    required this.sections,
    this.paper = const UiThemeData.paper(),
    this.footer,
  });
  final String title, description;
  final String? brand, rtlBrand;
  final List<Widget> sections;
  final Widget? footer;
  final UiThemeData paper;

  @override
  State<ReferenceApp> createState() {
    return _ReferenceAppState();
  }
}

final class _ReferenceAppState extends State<ReferenceApp> {
  ReferenceThemeMode _mode = ReferenceThemeMode.paper;
  bool _isRtl = false;

  @override
  Widget build(BuildContext context) {
    final themeData = _mode.resolve(widget.paper);

    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: widget.title,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: _isRtl ? UiTypography.rtlFontFamily : null,
        package: _isRtl ? UiTypography.fontPackage : null,
        scaffoldBackgroundColor: themeData.colors.cream0,
        colorScheme: ColorScheme.fromSeed(
          seedColor: themeData.colors.ai4,
          brightness: _mode.isDark ? Brightness.dark : Brightness.light,
        ),
      ),
      home: UiTheme(
        data: themeData,
        child: Directionality(
          textDirection: _isRtl ? TextDirection.rtl : TextDirection.ltr,
          child: DefaultTextStyle.merge(
            style: TextStyle(
              fontFamily: _isRtl ? 'Vazirmatn' : null,
              package: _isRtl ? 'ui_kit' : null,
            ),
            child: ReferenceDesignKitPage(
              app: widget,
              mode: _mode,
              isRtl: _isRtl,
              onModeChanged: _setMode,
              onDirectionChanged: _setDirection,
            ),
          ),
        ),
      ),
    );
  }

  void _setMode(ReferenceThemeMode mode) {
    setState(() {
      _mode = mode;
    });
  }

  void _setDirection(bool isRtl) {
    setState(() {
      _isRtl = isRtl;
    });
  }
}

final class ReferenceDesignKitPage extends StatelessWidget {
  const ReferenceDesignKitPage({
    required this.app,
    required this.mode,
    required this.isRtl,
    required this.onModeChanged,
    required this.onDirectionChanged,
    super.key,
  });

  final ReferenceApp app;
  final ReferenceThemeMode mode;
  final bool isRtl;
  final ValueChanged<ReferenceThemeMode> onModeChanged;
  final ValueChanged<bool> onDirectionChanged;

  @override
  Widget build(BuildContext context) {
    final theme = UiTheme.of(context);

    return Scaffold(
      backgroundColor: theme.colors.cream0,
      body: ColoredBox(
        color: theme.colors.cream0,
        child: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              ReferenceTopBar(
                paper: app.paper,
                mode: mode,
                isRtl: isRtl,
                onModeChanged: onModeChanged,
                onDirectionChanged: onDirectionChanged,
              ),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.only(bottom: 90),
                  child: ReferencePageWidth(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: <Widget>[
                        ReferenceHero(
                          mode: mode,
                          brand: app.brand,
                          rtlBrand: app.rtlBrand,
                          description: app.description,
                        ),
                        ...app.sections,
                        ThemesSection(
                          number: (app.sections.length + 1).toString().padLeft(
                            2,
                            "0",
                          ),
                          paper: app.paper,
                          activeMode: mode,
                          onModeChanged: onModeChanged,
                        ),
                        ?app.footer,
                        const ReferenceFooter(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

final class ReferencePageWidth extends StatelessWidget {
  const ReferencePageWidth({required this.child, super.key});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final horizontalPadding = width < 720 ? 20.0 : 40.0;

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1180),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: horizontalPadding),
          child: child,
        ),
      ),
    );
  }
}
