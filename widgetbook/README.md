# figuredout_ui_widgetbook

The live components and guides for [`figuredout_ui`](../README.md), published at
<https://alphaartrem.github.io/figuredout_ui_flutter/>. It is a separate package, so the
library never depends on `widgetbook`.

## Running it

```bash
flutter pub get
dart run build_runner build -d
flutter run -d chrome
```

The site is built for its Pages address with:

```bash
flutter build web --release --base-href /figuredout_ui_flutter/
```

`lib/main.directories.g.dart` is generated and not committed, so run `build_runner` first.

## Checks

```bash
flutter analyze
flutter test
```

- The web build is the only check that compiles every use case: analysing the library does not.
- `test/use_cases_layout_test.dart` pumps the pages at all three window classes in light and
  dark, plus Graphite and 200% text on the compact width, and fails on any overflow. The list of pages in it
  is written by hand, so **add a line for every new page**.

## Adding a use case

Annotate a builder function. Every component gets at least one, with a doc comment saying what
it is for and when to reach for it instead of the alternative.

```dart
/// What this is for.
@widgetbook.UseCase(name: 'Primary', type: FoButton, path: '02 Primitives')
Widget buildFoButtonPrimary(BuildContext context) => const MyUseCase();
```

`path` sets the navigation folder. Folders sort alphabetically, so the numeric prefix is the
order, and the prefix is visible because Widgetbook cannot hide it. The folders are:

`00 Guides`, `01 Foundations`, `02 Primitives`, `03 Patterns`, `04 Charts`, `05 Dashboard`,
`06 Production`.

The guide pages are not annotated. They live in `lib/guides/` and are listed by hand, in
reading order, in `lib/guides/guides.dart`; Introduction is also the home page.

## Themes and addons

The site starts in the visitor's system mode. The Theme addon switches the whole site, the
navigation and panels included, and the choice is kept in the URL.

| Addon | Why |
| --- | --- |
| Theme: Light, Dark, Dark · Graphite | A component that only reads right in one of them is not finished. |
| Viewport: None, Compact 480, Medium 760, Expanded 1280 | Full width by default, so guides read as pages; then the three `FoWindowClass` bands rather than devices. |
| Text scale: 1.0 to 1.6 | Raise it before calling a layout done. |
| Alignment | Shows whether a component sizes itself or fills what it is given. |
| Inspector | The widget tree, in place. |
