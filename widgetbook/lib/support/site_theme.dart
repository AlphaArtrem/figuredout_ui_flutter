import 'dart:async';

import 'package:figuredout_ui/figuredout_ui.dart';
import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

/// The product name the site is branded with.
const String siteTitle = 'FiguredOut UI';

/// Theme names are written into the URL (`theme={name:Dark}`), so renaming one
/// breaks every link that was shared with it.
const String lightThemeName = 'Light';

/// See [lightThemeName].
const String darkThemeName = 'Dark';

/// See [lightThemeName].
const String graphiteThemeName = 'Dark · Graphite';

/// The one theme choice behind the whole site: the canvas and the chrome
/// around it.
///
/// It starts in the visitor's system mode and then follows the Theme addon, so
/// a link that already names a theme wins over the system.
class SiteTheme extends WidgetbookIntegration {
  /// Creates the site theme for a visitor whose system is in [platform] mode.
  SiteTheme(Brightness platform)
      : _initialName =
            platform == Brightness.dark ? darkThemeName : lightThemeName {
    name = ValueNotifier<String>(_initialName);
    addon = MaterialThemeAddon(
      themes: _themes,
      initialTheme: _themes.firstWhere(
        (WidgetbookTheme<ThemeData> t) => t.name == _initialName,
      ),
    );
  }

  static final List<WidgetbookTheme<ThemeData>> _themes =
      <WidgetbookTheme<ThemeData>>[
    WidgetbookTheme<ThemeData>(name: lightThemeName, data: FoTheme.light()),
    WidgetbookTheme<ThemeData>(name: darkThemeName, data: FoTheme.dark()),
    WidgetbookTheme<ThemeData>(
      name: graphiteThemeName,
      data: FoTheme.dark(palette: FoDarkPalette.graphite),
    ),
  ];

  final String _initialName;
  bool _disposed = false;

  /// The name of the theme in force.
  late final ValueNotifier<String> name;

  /// The canvas's theme switcher.
  late final MaterialThemeAddon addon;

  /// Whether the theme in force is a dark one.
  ThemeMode get mode =>
      name.value == lightThemeName ? ThemeMode.light : ThemeMode.dark;

  /// The theme for Widgetbook's own navigation, panels and home page.
  ThemeData get chrome {
    final ThemeData base = _themes
        .firstWhere(
          (WidgetbookTheme<ThemeData> t) => t.name == name.value,
          orElse: () => _themes.first,
        )
        .data;
    final FoColors colors = base.extension<FoThemeExt>()!.colors;
    return base.copyWith(
      // The selected row in the navigation tree reads this; the package's
      // sunken grey is too faint to say "you are here".
      colorScheme: base.colorScheme.copyWith(
        secondaryContainer: colors.primarySoft,
      ),
      expansionTileTheme: const ExpansionTileThemeData(
        shape: RoundedRectangleBorder(),
        collapsedShape: RoundedRectangleBorder(),
      ),
    );
  }

  @override
  void onInit(WidgetbookState state) => _follow(state);

  @override
  void onChange(WidgetbookState state) => _follow(state);

  /// Releases the notifier.
  void dispose() {
    _disposed = true;
    name.dispose();
  }

  void _follow(WidgetbookState state) {
    final String next = FieldCodec.decodeQueryGroup(
          state.queryParams[addon.groupName],
        )['name'] ??
        _initialName;
    // Widgetbook reports changes while it is building (the first route is
    // applied that way), when a rebuild must not be requested.
    scheduleMicrotask(() {
      if (_disposed) return;
      if (_themes.any((WidgetbookTheme<ThemeData> t) => t.name == next)) {
        name.value = next;
      }
    });
  }
}
