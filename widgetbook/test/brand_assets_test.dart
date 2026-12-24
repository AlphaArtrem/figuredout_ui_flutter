/// Renders the README banner and the web icons from their widgets.
///
/// Every run pumps each one at its real size in both themes. To rewrite the
/// PNGs as well:
///
///     cd widgetbook && flutter test test/brand_assets_test.dart --dart-define=WRITE_BRAND_ASSETS=true
///
/// There is no pixel comparison: text rasterises differently on each OS.
library;

import 'dart:convert';
import 'dart:io';
import 'dart:ui' as ui;

import 'package:figuredout_ui/figuredout_ui.dart';
import 'package:figuredout_ui_widgetbook/internal/brand_mark.dart';
import 'package:figuredout_ui_widgetbook/internal/readme_hero.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

const bool _write = bool.fromEnvironment('WRITE_BRAND_ASSETS');

/// Without this the test environment draws every glyph as a box.
Future<void> _loadFonts() async {
  final List<Object?> manifest = json.decode(
    await rootBundle.loadString('FontManifest.json'),
  ) as List<Object?>;
  for (final Map<String, Object?> family
      in manifest.cast<Map<String, Object?>>()) {
    final FontLoader loader = FontLoader(family['family']! as String);
    for (final Map<String, Object?> font
        in (family['fonts']! as List<Object?>).cast<Map<String, Object?>>()) {
      loader.addFont(rootBundle.load(font['asset']! as String));
    }
    await loader.load();
  }
}

/// Pumps [child] at [size] and, when writing, saves it to every entry of
/// [outputs]: path to width in pixels.
Future<void> _render(
  WidgetTester tester,
  Widget child, {
  required ThemeData theme,
  required Size size,
  required Map<String, int> outputs,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = size;
  addTearDown(tester.view.reset);

  final GlobalKey boundary = GlobalKey();
  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: theme,
      themeAnimationDuration: Duration.zero,
      home: RepaintBoundary(key: boundary, child: child),
    ),
  );
  await tester.pumpAndSettle();
  expect(tester.takeException(), isNull);

  if (!_write) return;
  final RenderRepaintBoundary render =
      boundary.currentContext!.findRenderObject()! as RenderRepaintBoundary;
  await tester.runAsync(() async {
    for (final MapEntry<String, int> output in outputs.entries) {
      final ui.Image image =
          await render.toImage(pixelRatio: output.value / size.width);
      final ByteData data =
          (await image.toByteData(format: ui.ImageByteFormat.png))!;
      image.dispose();
      File(output.key).writeAsBytesSync(data.buffer.asUint8List());
    }
  });
}

/// Real shadows for the duration of [body]. The binding checks the flag is
/// restored before the test ends, so a tear-down would be too late.
Future<void> _withShadows(Future<void> Function() body) async {
  debugDisableShadows = false;
  try {
    await body();
  } finally {
    debugDisableShadows = true;
  }
}

void main() {
  setUpAll(_loadFonts);

  final Map<String, ThemeData Function()> themes =
      <String, ThemeData Function()>{
    'light': FoTheme.light,
    'dark': FoTheme.dark,
  };

  for (final MapEntry<String, ThemeData Function()> theme in themes.entries) {
    testWidgets('README hero, ${theme.key}', (WidgetTester tester) async {
      await _withShadows(
        () => _render(
          tester,
          const ReadmeHero(),
          theme: theme.value(),
          size: ReadmeHero.size,
          outputs: <String, int>{
            '../.github/assets/hero-${theme.key}.png': 1280,
          },
        ),
      );
    });

    for (final bool maskable in <bool>[false, true]) {
      final String name = maskable ? 'maskable icon' : 'icon';
      testWidgets('$name, ${theme.key}', (WidgetTester tester) async {
        const double size = 512;
        final String stem = maskable ? 'Icon-maskable' : 'Icon';
        await _withShadows(
          () => _render(
            tester,
            BrandMark(size: size, maskable: maskable),
            theme: theme.value(),
            size: const Size.square(size),
            // The committed icons are the light theme's.
            outputs: theme.key != 'light'
                ? const <String, int>{}
                : <String, int>{
                    'web/icons/$stem-192.png': 192,
                    'web/icons/$stem-512.png': 512,
                    if (!maskable) 'web/favicon.png': 16,
                  },
          ),
        );
      });
    }
  }
}
