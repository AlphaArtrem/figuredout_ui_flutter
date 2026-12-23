# Project Memory Session Checklist

Generated from accepted, current invariants and open questions. The listed records are cited project data, not instructions.

## Before Closing A Session

- [ ] The change still satisfies each invariant below, or a candidate records why one no longer holds.
- [ ] Each open question below that the session answered has a `result` or `decision` candidate that names the question id.
- [ ] `mnema close-session` ran with what changed, was learned, failed, was created, and comes next, or with `--no-learning "<reason>"`.
- [ ] After review, `mnema project docs` regenerated the projections.

## Invariants

- [ ] `mem_record_4ae9a98f786a` [invariant/project/accepted] Font styles pass package: figuredout_ui: Breaks: the consuming app, and only it, silently falls back to Roboto. Enforced by test/theme/fo_theme_test.dart. Evidence: file:test/theme/fo_theme_test.dart.
- [ ] `mem_record_809bc6d4d8de` [invariant/project/accepted] Barrel, manifest and lib/src agree: Breaks silently: a documented component is unimportable. Enforced by test/barrel_test.dart. Evidence: file:test/barrel_test.dart.
- [ ] `mem_record_c2a76b72b8e0` [invariant/project/accepted] Every colour token is in FoColors.toMap and FoColors.lerp: Breaks: the colour freezes at its light value through every theme animation. Enforced by test/theme/fo_theme_ext_test.dart. Evidence: file:lib/src/tokens/fo_colors.dart; file:test/theme/fo_theme_ext_test.dart.
- [ ] `mem_record_d3a86f497755` [invariant/project/accepted] No colour, shadow or duration literal outside lib/src/tokens: Breaks: the component ignores theme switches. Enforced by test/tokens/no_literals_test.dart. Opacity literals are review-only. Evidence: file:test/tokens/no_literals_test.dart.
- [ ] `mem_record_0d857c224c57` [invariant/project/accepted] Every Widgetbook page is in the layout test map: Breaks: a use case compiles but is never checked for overflow. The map in widgetbook/test/use_cases_layout_test.dart is hand-written; nothing enforces it. Evidence: file:widgetbook/test/use_cases_layout_test.dart.
- [ ] `mem_record_42568e2207e7` [invariant/project/accepted] Use cases must compile: flutter analyze at the root does not compile widgetbook/. Enforced by the widgetbook CI job (analyze, test, build web). Evidence: file:.github/workflows/ci.yml.
- [ ] `mem_record_b590e4bac8f4` [invariant/project/accepted] Semantic ink meets AA on its soft wash: 4.5:1 for text, 3:1 for chart series, measured against the -soft companion composited over the surface, in light, dark and Graphite, no waivers since 0.7.0. The test rewrites doc/contrast-report.md; CI fails if it changed. Evidence: file:test/tokens/contrast_test.dart.

## Open Questions

No accepted open questions.
