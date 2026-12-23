import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';
import 'package:widgetbook_annotation/widgetbook_annotation.dart' as widgetbook;

import 'guides/guides.dart';
import 'guides/introduction.dart';
import 'main.directories.g.dart';
import 'support/site_header.dart';
import 'support/site_theme.dart';

void main() {
  runApp(const FiguredOutWidgetbook());
}

/// The live surface and docs site for `figuredout_ui`, and the only thing that
/// compiles the use cases.
///
/// `flutter analyze` on the library does not look at this package, so a use
/// case can be broken while the library is green. `flutter build web --release`
/// from here is the gate that catches it.
@widgetbook.App()
class FiguredOutWidgetbook extends StatefulWidget {
  /// Creates the Widgetbook app.
  const FiguredOutWidgetbook({this.initialRoute = '/', super.key});

  /// Where to start when the page's URL names no route.
  final String initialRoute;

  @override
  State<FiguredOutWidgetbook> createState() => _FiguredOutWidgetbookState();
}

class _FiguredOutWidgetbookState extends State<FiguredOutWidgetbook> {
  // Widgetbook reads its addons, integrations and directories once, so these
  // are built once and kept.
  late final SiteTheme _theme = SiteTheme(
    WidgetsBinding.instance.platformDispatcher.platformBrightness,
  );

  late final List<WidgetbookAddon<dynamic>> _addons =
      <WidgetbookAddon<dynamic>>[
    // The theme switcher is the whole point: the surface ladder runs in every
    // theme and a component that only reads right in one is not finished.
    _theme.addon,
    // Full width first, so guides read as pages and not inside a phone frame.
    // The rest are named for the three window classes rather than for devices,
    // so a FoWindowClass branch is exercisable rather than merely plausible.
    ViewportAddon(<ViewportData>[
      Viewports.none,
      _viewport('Compact 480', 480, 900),
      _viewport('Medium 760', 760, 1024),
      _viewport('Expanded 1280', 1280, 900),
    ]),
    // The accessibility check Flutter otherwise never gets. Steps of 0.1 from
    // 1.0, so 1.3 and 1.6 are both reachable.
    TextScaleAddon(min: 1.0, max: 1.6),
    AlignmentAddon(),
    InspectorAddon(),
  ];

  late final List<WidgetbookNode> _directories = <WidgetbookNode>[
    guidesFolder,
    ...directories,
  ];

  @override
  void dispose() {
    _theme.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: _theme.name,
      builder: (BuildContext context, String _, Widget? __) {
        final ThemeData chrome = _theme.chrome;
        return Widgetbook.material(
          initialRoute: widget.initialRoute,
          directories: _directories,
          addons: _addons,
          integrations: <WidgetbookIntegration>[_theme],
          themeMode: _theme.mode,
          lightTheme: chrome,
          darkTheme: chrome,
          appBuilder: _useCaseApp,
          header: const SiteHeader(),
          home: const IntroductionGuide(),
        );
      },
    );
  }

  /// The app each use case is mounted in. It takes the site's title and theme:
  /// Widgetbook's own wrapper would reset the browser tab's title to nothing.
  static Widget _useCaseApp(BuildContext context, Widget child) => MaterialApp(
        title: siteTitle,
        theme: Theme.of(context),
        debugShowCheckedModeBanner: false,
        home: Material(child: child),
      );

  static ViewportData _viewport(String name, double width, double height) =>
      ViewportData(
        name: name,
        width: width,
        height: height,
        pixelRatio: 2,
        platform: TargetPlatform.android,
      );
}
