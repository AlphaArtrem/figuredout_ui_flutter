# Contributing to FiguredOut UI

Thanks for helping. `figuredout_ui` is a presentational Flutter component library: props in, callbacks out,
and no user-facing strings of its own.

## Setup

Flutter 3.27 or newer is supported. CI uses 3.44.4 stable.

```bash
flutter pub get
cd widgetbook
flutter pub get
dart run build_runner build -d
flutter run -d chrome   # the Widgetbook
```

## Checks

Run these before opening a pull request (CI runs the same):

```bash
dart format --output=none --set-exit-if-changed lib test
flutter analyze lib test
flutter test                      # rewrites doc/contrast-report.md; commit any diff
dart pub publish --dry-run        # a package check only; the package is installed from GitHub
```

```bash
cd widgetbook
dart run build_runner build -d
find lib test -name '*.dart' ! -name '*.g.dart' -print0 | xargs -0 dart format --output=none --set-exit-if-changed
flutter analyze
flutter test                      # pumps the use cases and fails on overflow
flutter build web --release       # the only check that compiles the use cases for web
```

## Adding a component

- [ ] Component in `lib/src/`, exported from the barrel `lib/figuredout_ui.dart`.
- [ ] Entry in `components.manifest.json`.
- [ ] Tests for behaviour.
- [ ] A Widgetbook use case, or the component is invisible to the next agent.
- [ ] A line for that use case in `widgetbook/test/use_cases_layout_test.dart`, or it is never pumped.
- [ ] Docs: `COMPONENT_GUIDE.md` (and `README.md` when public imports change) and a `CHANGELOG.md` entry.

## Design rules

Read the rules in `AGENTS.md` first. Tokens live in `lib/src/tokens/fo_tokens.dart`; never hardcode a colour,
shadow, duration or opacity in a component.

## README hero

The hero images are rendered from real widgets. Regenerate them after a visual change:

```bash
cd widgetbook && flutter test test/brand_assets_test.dart --dart-define=WRITE_BRAND_ASSETS=true
```

## Optional: project memory

The repo ships a project memory ledger in `.mnema/`. If you use [Mnema](https://github.com/AlphaArtrem/mnema)
(optional, as-is, under its own licence), run `mnema boot --task "<task>"` at the start and
`mnema close-session` at the end. Your contributions and changes go to this repository, never to Mnema.
Everything works without it.

## Licence

By contributing you agree your contributions are licensed under the MIT licence of this project.

See also `CODE_OF_CONDUCT.md` and `SECURITY.md`.
