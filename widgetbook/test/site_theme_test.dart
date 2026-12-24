import 'package:figuredout_ui/figuredout_ui.dart';
import 'package:figuredout_ui_widgetbook/guides/introduction.dart';
import 'package:figuredout_ui_widgetbook/main.dart';
import 'package:figuredout_ui_widgetbook/support/site_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:widgetbook/widgetbook.dart';

Future<void> _pumpSite(
  WidgetTester tester, {
  required Brightness system,
  String route = '/',
}) async {
  tester.view.physicalSize = const Size(1600, 1000);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
  tester.platformDispatcher.platformBrightnessTestValue = system;
  addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
  await tester.pumpWidget(FiguredOutWidgetbook(initialRoute: route));
  await tester.pumpAndSettle();
}

/// The theme of the navigation panel, which is chrome rather than canvas.
ThemeData _chrome(WidgetTester tester) =>
    Theme.of(tester.element(find.byType(SiteHeader)));

void main() {
  testWidgets('starts light when the system is light', (tester) async {
    await _pumpSite(tester, system: Brightness.light);

    expect(_chrome(tester).brightness, Brightness.light);
    expect(find.byType(IntroductionGuide), findsOneWidget);
  });

  testWidgets('starts dark when the system is dark', (tester) async {
    await _pumpSite(tester, system: Brightness.dark);

    expect(_chrome(tester).brightness, Brightness.dark);
  });

  testWidgets('the theme addon re-themes the chrome', (tester) async {
    await _pumpSite(tester, system: Brightness.light);
    final WidgetbookState state = WidgetbookState.of(
      tester.element(find.byType(SiteHeader)),
    );

    for (final (String name, FoColors colors) in <(String, FoColors)>[
      ('Dark', FoColors.dark),
      ('Dark · Graphite', FoColors.graphite),
      ('Light', FoColors.light),
    ]) {
      state.updateQueryField(group: 'theme', field: 'name', value: name);
      await tester.pumpAndSettle();

      expect(_chrome(tester).scaffoldBackgroundColor, colors.bg, reason: name);
    }
  });

  testWidgets('a link that names a theme wins over the system', (tester) async {
    await _pumpSite(
      tester,
      system: Brightness.dark,
      route: '/?path=00-guides/design-rules/design-rules&theme={name:Light}',
    );

    expect(_chrome(tester).brightness, Brightness.light);
  });
}
