<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset=".github/assets/hero-dark.png">
    <img src=".github/assets/hero-light.png" alt="FiguredOut UI: a tokenised Flutter design system. Charts, forms, status chips and stat cards from the library, shown as a collage" width="100%">
  </picture>
</p>

# FiguredOut UI

`figuredout_ui`

[![CI](https://github.com/AlphaArtrem/figuredout_ui_flutter/actions/workflows/ci.yml/badge.svg)](https://github.com/AlphaArtrem/figuredout_ui_flutter/actions/workflows/ci.yml)
[![License: MIT](https://img.shields.io/badge/license-MIT-blue.svg)](LICENSE)
[![Flutter](https://img.shields.io/badge/flutter-%3E%3D3.27-02569b.svg)](https://docs.flutter.dev/)
[![Widgetbook](https://img.shields.io/badge/docs-Widgetbook-0a7e8c.svg)](https://alphaartrem.github.io/figuredout_ui_flutter/)

A presentational Flutter design system: tokens, light and dark themes, primitives, application patterns and
charts. Props go in, callbacks come out, nothing fetches data, and every user-facing string is a parameter, so
apps can localise it. It needs no state-management library. It is the Flutter sibling of
[`@figuredout/ui-web`](https://github.com/AlphaArtrem/figuredout-ui-web) and shares its visual language. The
repository carries `COMPONENT_GUIDE.md` and `components.manifest.json` so coding agents can compose UI correctly.

**📖 Docs:** <https://alphaartrem.github.io/figuredout_ui_flutter/> (the live Widgetbook, with guide pages and a use case for each component)

**🤖 Set it up with your AI agent.** Paste this into your coding agent:

```text
Set up figuredout_ui (FiguredOut UI) in this Flutter project.
1. Add it to pubspec.yaml as a git dependency, then run flutter pub get:
   dependencies:
     figuredout_ui:
       git:
         url: https://github.com/AlphaArtrem/figuredout_ui_flutter.git
         ref: main
2. Import 'package:figuredout_ui/figuredout_ui.dart'.
3. Set theme: FoTheme.light() and darkTheme: FoTheme.dark() on MaterialApp.
4. Before composing any UI, read COMPONENT_GUIDE.md and components.manifest.json from the
   package root. The root is the rootUri of figuredout_ui in .dart_tool/package_config.json.
5. Read design values only through context.foColors, context.foText, context.foSpacing,
   context.foRadii, context.foShadows and context.foCharts.
6. Never hardcode colours, shadows or durations.
7. Pass every user-facing string as a parameter; the package holds no copy.
```

## Highlights

- **Surface ladder and elevation:** four surface steps and three shadow steps, so position means something.
- **Light and dark:** both themes are first-class, with an optional neutral dark palette (`FoDarkPalette.graphite`).
- **Accessibility:** tests measure ink contrast to WCAG ratios and lay out the Widgetbook use cases at 200% text.
- **Three window classes:** patterns reflow for phone, tablet and desktop widths (`FoWindowClass`).
- **Charts:** wrappers over `fl_chart` with a categorical palette, a view-as-table state and entry animation off.
- **Offline fonts:** Geist and Geist Mono are bundled, not fetched.
- **Agent-ready docs:** a component guide and a machine-readable manifest sit in the package root.

## Install

The package is installed from GitHub. Add it to `pubspec.yaml`:

```yaml
dependencies:
  figuredout_ui:
    git:
      url: https://github.com/AlphaArtrem/figuredout_ui_flutter.git
      ref: main
```

Then run `flutter pub get`. For a reproducible build, pin a tag or commit SHA in `ref`. It needs Flutter
`>=3.27.0` and Dart `>=3.3.0`.

## Quick start

Set both themes on the app:

```dart
import 'package:figuredout_ui/figuredout_ui.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(
    MaterialApp(
      theme: FoTheme.light(),
      darkTheme: FoTheme.dark(),
      home: const Scaffold(body: Center(child: OrderCard())),
    ),
  );
}
```

Then compose components, reaching design values through the `context.fo*` extension so they follow the theme:

```dart
class OrderCard extends StatelessWidget {
  const OrderCard({super.key});

  @override
  Widget build(BuildContext context) {
    return FoCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text('Order 1042', style: context.foText.title),
          SizedBox(height: context.foSpacing.sm),
          const FoStatusChip.tone(label: 'Ready', tone: FoStatusTone.success),
          SizedBox(height: context.foSpacing.lg),
          FoButton(
            label: 'Approve',
            variant: FoButtonVariant.primary,
            onPressed: () {},
          ),
        ],
      ),
    );
  }
}
```

## Component surface

The main components by group. The full export list, including supporting types, is in
[`components.manifest.json`](components.manifest.json); how to choose between them is in the
[Component guide](COMPONENT_GUIDE.md).

Primitives:
`FoButton`, `FoIconButton`, `FoCard`, `FoTextField`, `FoDropdownField`, `FoDateField`, `FoNumberField`, `FoChoiceGroup`, `FoPinPad`, `FoSwitchTile`, `FoSegmentedControl`, `FoStatusChip`, `FoBadge`, `FoThemeToggle`, `FoProgressBar`, `FoProportionBar`, `FoSizeValueStrip`, `FoDisclosure`, `FoAvatar`, `FoColourSwatch`, `FoDisc`, `FoKeyHint`, `FoSkeleton`, `FoSpinner`, `FoBooleanCell`, `FoHint`, `FoSectionHeader`, `FoSectionSurface`, `FoFocusRing`

Shell and layout:
`FoShellScaffold`, `FoShellAppBar`, `FoScaffold`, `FoAppBar`, `FoPageHeader`, `FoResponsiveTileGrid`, `FoEqualHeightRow`, `FoSeamGrid`, `FoListDetailLayout`, `FoSidePanel`, `FoListCard`, `FoActionBar`

Data and overviews:
`FoDataTable`, `FoCellText`, `FoMatrixTable`, `FoPaginationBar`, `FoFilterBar`, `FoToolbar`, `FoStatusTabs`, `FoStatCard`, `FoMetricCard`, `FoDescriptionList`, `FoDetailTable`, `FoStageRail`, `FoAttentionList`, `FoChecklist`, `FoShortfallCard`, `FoCapacityGrid`, `FoTimeline`, `FoListGroup`

Forms, flows and finding:
`FoFormPresenter`, `FoFormSurface`, `FoFormSection`, `FoFormActions`, `FoStepFlow`, `FoStepper`, `FoSizeCountGrid`, `FoQuantityMatrix`, `FoEntryListEditor`, `FoReasonField`, `FoReasonDialog`, `FoLookupPicker`, `FoSearchPalette`, `FoDateRangePicker`, `FoScanField`, `FoScanViewfinder`, `FoAttachmentGrid`, `FoPrintPreview`

Feedback and help:
`FoDialog`, `FoToast`, `FoInfoBanner`, `FoEmptyState`, `FoPageState`, `FoDoneState`, `FoOutboxItem`, `FoConsequenceList`, `FoChangeDiff`, `FoHelpGuide`, `FoMarkedScreenshot`, `FoHelpfulVote`

Charts:
`FoChartShell`, `FoTrendChart`, `FoBarChart`, `FoParetoChart`, `FoStageFunnel`, `FoSparkline`, `FoChartLegend`, `FoChartTheme`

## Token catalogue

Read these through the `context.fo*` extension.

- Surfaces (`context.foColors`): `bg`, `surface`, `surfaceRaised`, `surfaceSunken`
- Ink: `fg`, `fgMuted`, `fgSubtle`
- Structure: `edge`, `edgeStrong`
- Brand and focus: `primary`, `primaryHover`, `primaryFg`, `primarySoft`, `accent`, `accentFg`, `focusRing`
- Status: `success`, `warning`, `danger`, `info` plus `Soft` companions (`successSoft`, ...), `dangerFg`, `warningRing`
- Swatches: `swatchRing`
- Charts (`context.foCharts`): `categorical`, `sequential`, `grid`, `axisLabel`, `targetLine`, `track`
- Type (`context.foText`): `display`, `title`, `subtitle`, `body`, `label`, `caption`, `numeric`
- Spacing (`context.foSpacing`): `xs`, `sm`, `md`, `lg`, `xl`, `xxl`, `xxxl`
- Radii (`context.foRadii`): `sm`, `md`, `card`, `lg`, `pill`
- Elevation (`context.foShadows`): `raised`, `hover`, `overlay`
- Motion: `FoMotion.fast`, `FoMotion.normal`, `FoMotion.standard`

## Design principles

The surface ladder has four steps in both themes: `surfaceSunken` is a hole (fields, tracks, wells), `bg` is
the page, `surface` rests on it (cards, tables, panels) and `surfaceRaised` is lifted (dialogs, menus, toasts,
hovered rows). Which surface something sits on is its meaning, not a preference.

1. A hairline is a foreground decoration, never `decoration.border`.
2. Three elevation steps and no more: `raised`, `hover`, `overlay`.
3. Mono uppercase captions name values; mono tabular figures are values.
4. One duration and one curve: `FoMotion.normal` with `FoMotion.standard`, or `FoMotion.fast` under 200ms.
5. One focus treatment: a 4dp ring in `focusRing`.
6. No left accent borders: tone is a soft fill, a tinted hairline and an icon, never a bar on the leading edge.

Measured contrast is in [`doc/contrast-report.md`](doc/contrast-report.md).

## Fonts

Geist and Geist Mono ([OFL-1.1](lib/fonts/OFL.txt), from
[vercel/geist-font](https://github.com/vercel/geist-font) v1.7.2) are bundled as static weights (400, 500, 600
and 700 sans; 400 and 500 mono) rather than fetched, so apps work offline.

Every text style in the package passes `package: 'figuredout_ui'` alongside its family. If you write your own
`TextStyle` with `fontFamily: 'Geist'`, pass that `package:` too, or the family is looked up in your app's font
manifest and silently falls back to the platform font.

Geist covers Latin only. An app that needs another script bundles its own face and passes it to the theme:

```dart
MaterialApp(
  theme: FoTheme.light(fontFamilyFallback: const <String>['NotoSansDevanagari']),
  darkTheme: FoTheme.dark(fontFamilyFallback: const <String>['NotoSansDevanagari']),
)
```

The family is looked up in the **app's** font manifest. Adding it afterwards with
`textTheme.apply(fontFamilyFallback: ...)` does not work: the package on these styles rewrites every fallback
entry to `packages/figuredout_ui/<family>`, which does not exist.

## Contributing

Contributions are welcome; see [CONTRIBUTING.md](CONTRIBUTING.md).

## Security

Report vulnerabilities privately; see [SECURITY.md](SECURITY.md).

## License

[MIT](LICENSE). The bundled fonts are licensed under OFL-1.1; see [`lib/fonts/OFL.txt`](lib/fonts/OFL.txt).
