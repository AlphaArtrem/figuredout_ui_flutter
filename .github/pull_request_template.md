## What and why

## Checklist

- [ ] `dart format --output=none --set-exit-if-changed lib test`
- [ ] `flutter analyze lib test`
- [ ] `flutter test` (and `doc/contrast-report.md` committed if it changed)
- [ ] `cd widgetbook && dart run build_runner build -d && flutter analyze && flutter test`
- [ ] `cd widgetbook && flutter build web --release`
- [ ] Widgetbook use case added or updated, and listed in `widgetbook/test/use_cases_layout_test.dart`
- [ ] `components.manifest.json` updated (if components or exports changed)
- [ ] `CHANGELOG.md` entry
- [ ] No hardcoded colours, shadows or durations (tokens only)
