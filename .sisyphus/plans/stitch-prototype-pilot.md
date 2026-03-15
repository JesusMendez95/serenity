# Stitch Prototype Pilot

## TL;DR
> **Summary**: Run a tightly scoped Google Stitch pilot for `serenity` by generating one App-mode prototype artifact with Stitch, freezing it into project docs, and translating the selected design into a Flutter-native replacement for the existing `/prototype` screen.
> **Deliverables**:
> - dev-only Stitch artifact freeze workflow under `tools/stitch/`
> - one frozen Stitch artifact set under `docs/prototype/stitch-pilot/`
> - Flutter-native prototype screen implementation under `lib/features/prototype/`
> - widget and smoke coverage proving route continuity and responsive rendering
> - translation notes documenting what was preserved, simplified, or intentionally changed
> **Effort**: Medium
> **Parallel**: NO
> **Critical Path**: 1 -> 2 -> 3 -> 4 -> 5 -> 6

## Context
### Original Request
Study Google Stitch documentation deeply enough to understand its capabilities and the available API, MCP, or SDK surfaces, then use that understanding to define how Stitch should be used for the web and mobile frontend of `serenity`.

### Interview Summary
- `serenity` is a Flutter starter targeting Android and web.
- The app currently uses Riverpod and GoRouter, with `home` and `prototype` features only.
- Official Stitch docs were reviewed via the live docs site, including prompting, device types, variants, MCP setup/guide/reference, and SDK pages.
- User selected `Prototype pilot` as the first Stitch-driven deliverable.
- The pilot must stay scoped; Stitch should inform the prototype, not become a runtime dependency in the Flutter app.

### Metis Review (gaps addressed)
- Defaulted the pilot to one App-mode screen rooted at `/prototype`, not a multi-screen flow.
- Defaulted to a frozen Stitch artifact generated during the pilot itself, but kept the automation dev-only and outside the Flutter runtime.
- Defaulted to no remote runtime assets, no custom fonts, and no project-wide design system extraction in pilot 1.
- Added a deterministic selection rubric for choosing one Stitch variant, so the implementer does not need to improvise.
- Added exact verification expectations for responsive layout, route continuity, build outputs, and documentation of any artifact-to-Flutter substitutions.

## Work Objectives
### Core Objective
Use Google Stitch as a dev-time design artifact generator to produce and freeze one App-mode prototype screen, then rebuild that screen natively in Flutter as the replacement for `lib/features/prototype/presentation/screens/prototype_screen.dart` while preserving `serenity`’s current Riverpod + GoRouter architecture.

### Deliverables
- `tools/stitch/package.json`
- `tools/stitch/generate-prototype-artifact.mjs`
- `tools/stitch/package-lock.json`
- `docs/prototype/stitch-pilot/brief.md`
- `docs/prototype/stitch-pilot/selected-variant.png`
- `docs/prototype/stitch-pilot/selected-variant.html`
- `docs/prototype/stitch-pilot/selection-report.md`
- `docs/prototype/stitch-pilot/translation-notes.md`
- `test/features/prototype/presentation/prototype_screen_test.dart`
- `lib/features/prototype/presentation/prototype_tokens.dart`
- `lib/features/prototype/presentation/widgets/prototype_hero_section.dart`
- `lib/features/prototype/presentation/widgets/prototype_support_card.dart`
- updated `lib/features/prototype/presentation/screens/prototype_screen.dart`
- updated `README.md` with a short Stitch pilot note referencing the frozen artifact location

### Definition of Done (verifiable conditions with commands)
- `node tools/stitch/generate-prototype-artifact.mjs` exits `0` with `STITCH_API_KEY` set and writes the frozen artifact files under `docs/prototype/stitch-pilot/`
- `flutter test test/smoke/router_smoke_test.dart` passes
- `flutter test test/features/prototype/presentation/prototype_screen_test.dart` passes
- `flutter analyze` returns `No issues found!`
- `flutter build apk --debug` produces `build/app/outputs/flutter-apk/app-debug.apk`
- `flutter build web` produces `build/web/`
- `timeout 90s flutter run -d chrome --web-port 7357` starts without an immediate exception

### Must Have
- Stitch generation uses App mode as the primary design surface
- exactly one selected variant is frozen into project docs before Flutter UI work begins
- the selected design is translated into Flutter widgets, not embedded as HTML and not shown in a WebView
- `/` -> `/prototype` -> `/` navigation keeps working
- any visual substitutions required by the Flutter implementation are documented in `docs/prototype/stitch-pilot/translation-notes.md`
- all styling stays local to the prototype feature in pilot 1

### Must NOT Have (guardrails, AI slop patterns, scope boundaries)
- no Stitch runtime dependency in the Flutter app
- no WebView, iframe, or HTML renderer approach
- no TypeScript/Node code outside `tools/stitch/`
- no global design-system extraction beyond local prototype tokens
- no new Flutter routes beyond the existing `/prototype`
- no remote runtime images, remote fonts, or network-bound UI assets
- no direct 1:1 Tailwind-to-Flutter widget translation
- no use of `mindlab` or any unrelated project artifacts

## Verification Strategy
> ZERO HUMAN INTERVENTION - all verification is agent-executed.
- Test decision: tests-after for the dev-only artifact freezer; strict TDD for the Flutter UI translation work
- QA policy: every task includes a happy path and a failure/edge path with exact commands or assertions
- Evidence: `.sisyphus/evidence/task-{N}-{slug}.{ext}`
- Route safety: rerun the existing smoke test after every prototype-screen change to confirm no route regressions

## Execution Strategy
### Parallel Execution Waves
> This pilot is serial because later tasks depend on the frozen artifact created in Task 1 and the contract defined in Task 2.

Wave 1: freeze the Stitch artifact (`quick` + `writing`)
Wave 2: define the Flutter test contract and red state (`quick`)
Wave 3: implement the Flutter-native prototype screen (`quick`)
Wave 4: responsive polish and translation notes (`quick` + `writing`)
Wave 5: final verification (`quick`)

### Dependency Matrix (full, all tasks)
- 1 -> none
- 2 -> 1
- 3 -> 2
- 4 -> 3
- 5 -> 4
- 6 -> 5

### Agent Dispatch Summary (wave -> task count -> categories)
- Wave 1 -> 1 task -> `quick`
- Wave 2 -> 1 task -> `quick`
- Wave 3 -> 2 tasks -> `quick`
- Wave 4 -> 1 task -> `writing`
- Wave 5 -> 1 task -> `quick`

## TODOs
> Implementation + Test = ONE task. Never separate.
> EVERY task MUST have: Agent Profile + Parallelization + QA Scenarios.

- [ ] 1. Freeze one App-mode Stitch artifact for the pilot

  **What to do**: Create `tools/stitch/package.json` with `@google/stitch-sdk` as the only dependency and `tools/stitch/generate-prototype-artifact.mjs` as a dev-only script. The script must read `STITCH_API_KEY`, create or reuse a Stitch project titled `Serenity Prototype Pilot`, generate one App-mode screen with this exact prompt: `A calm, high-legibility mobile prototype screen for a product named Serenity. Include a hero title, one sentence of supporting copy, one prominent primary CTA, and exactly three stacked supporting cards. Use teal accents, strong contrast, and a modern minimal style. Avoid photography, ecommerce, auth forms, dashboards, charts, bottom navigation, and complex forms.` Then generate exactly three variants using this exact refinement prompt: `Preserve the calm Serenity identity. Explore layout and color treatment only. Keep one primary CTA and exactly three supporting cards. Do not introduce photography, multi-screen flows, bottom navigation, or desktop-style multi-column layouts.` Use Stitch’s variant generation features to produce three options. Apply this deterministic selection rubric: (1) must be App-mode vertical hierarchy, (2) must not require remote imagery, (3) must expose one hero title, one supporting sentence, one CTA, and exactly three support cards, (4) must be implementable with standard Flutter Material widgets only, (5) if multiple variants still qualify, pick the first variant returned. Download the selected variant HTML and image into `docs/prototype/stitch-pilot/selected-variant.html` and `docs/prototype/stitch-pilot/selected-variant.png`. Write `docs/prototype/stitch-pilot/brief.md` containing the exact prompts and `docs/prototype/stitch-pilot/selection-report.md` containing the chosen variant id, rejected variant ids, and the pass/fail result for each rubric criterion.
  **Must NOT do**: Do not add Stitch or Node dependencies to the Flutter root `pubspec.yaml`; do not use the TypeScript SDK in the app runtime; do not select a design that needs custom fonts, remote images, or non-Material interaction patterns.

  **Recommended Agent Profile**:
  - Category: `quick` - Reason: bounded dev-tooling setup plus deterministic artifact freeze
  - Skills: [`mcp-builder`] - why needed: keeps the Stitch integration dev-only and grounded in the official MCP/SDK surfaces
  - Omitted: [`flutter-expert`] - why not needed: this task does not touch Flutter UI code yet

  **Parallelization**: Can Parallel: NO | Wave 1 | Blocks: 2, 3, 4, 5, 6 | Blocked By: none

  **References** (executor has NO interview context - be exhaustive):
  - Current target route: `lib/features/prototype/presentation/screens/prototype_screen.dart:6` - this is the screen the pilot will replace
  - Official docs: `https://stitch.withgoogle.com/docs/learn/device-types/` - App vs Web primary surface guidance
  - Official docs: `https://stitch.withgoogle.com/docs/learn/prompting/` - prompt refinement guidance
  - Official docs: `https://stitch.withgoogle.com/docs/learn/variants/` - one-to-five variants and creative range concepts
  - Official docs: `https://stitch.withgoogle.com/docs/sdk/tutorial/` - official SDK install and first design flow
  - Official docs: `https://stitch.withgoogle.com/docs/sdk/download-artifacts/` - HTML/image artifact download flow

  **Acceptance Criteria** (agent-executable only):
  - [ ] `tools/stitch/package.json` exists and lists `@google/stitch-sdk`
  - [ ] `node tools/stitch/generate-prototype-artifact.mjs` exits `0` when `STITCH_API_KEY` is set
  - [ ] `docs/prototype/stitch-pilot/brief.md`, `docs/prototype/stitch-pilot/selection-report.md`, `docs/prototype/stitch-pilot/selected-variant.html`, and `docs/prototype/stitch-pilot/selected-variant.png` exist
  - [ ] `selection-report.md` lists exactly three generated variants and exactly one selected variant
  - [ ] `selected-variant.html` is non-empty and contains a full HTML document

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Stitch artifact freeze succeeds
    Tool: Bash
    Steps: Run `cd tools/stitch && npm install`; export `STITCH_API_KEY`; run `node tools/stitch/generate-prototype-artifact.mjs`; assert output files exist and are non-empty.
    Expected: one selected artifact set is written under `docs/prototype/stitch-pilot/`; the report lists three generated variants and one selected winner.
    Evidence: .sisyphus/evidence/task-1-stitch-freeze.log

  Scenario: Stitch credentials or generation fail
    Tool: Bash
    Steps: Run the same script with a missing/invalid `STITCH_API_KEY` or if generation errors.
    Expected: the script exits non-zero with a clear message; no partial artifact is treated as selected; later tasks are not started.
    Evidence: .sisyphus/evidence/task-1-stitch-freeze-error.log
  ```

  **Commit**: YES | Message: `docs: freeze stitch pilot brief and selected artifact` | Files: `tools/stitch/*`, `docs/prototype/stitch-pilot/*`

- [ ] 2. Define the Flutter screen contract from the frozen artifact

  **What to do**: Read `docs/prototype/stitch-pilot/selected-variant.html` and extract the exact visible contract for the Flutter screen: one hero title, one supporting sentence, one primary CTA label, and exactly three supporting card titles. Create `test/features/prototype/presentation/prototype_screen_test.dart` with four test groups: (1) route-level smoke by pumping `ProviderScope(child: SerenityApp())` and navigating from `/` to `/prototype`, (2) content contract using the exact strings extracted from the artifact, (3) responsive render at `390x844`, and (4) responsive render at `1280x800`. In both responsive tests, assert `tester.takeException()` is `null` after `pumpAndSettle()`. Run the new test file and confirm it fails for missing behavior, not syntax or import issues.
  **Must NOT do**: Do not use placeholder strings; do not change implementation files before a correct red state exists; do not alter the existing `test/smoke/router_smoke_test.dart` expectations.

  **Recommended Agent Profile**:
  - Category: `quick` - Reason: tightly scoped contract extraction plus red-state test authoring
  - Skills: [`flutter-expert`, `test-driven-development`] - why needed: keeps the tests Flutter-native and enforces a real failing test before UI changes
  - Omitted: [`mcp-builder`] - why not needed: Stitch interaction is already frozen in Task 1

  **Parallelization**: Can Parallel: NO | Wave 2 | Blocks: 3, 4, 5, 6 | Blocked By: 1

  **References** (executor has NO interview context - be exhaustive):
  - Existing smoke pattern: `test/smoke/router_smoke_test.dart:6`
  - Current app bootstrap: `lib/main.dart:6`
  - Current app shell: `lib/app.dart:13`
  - Frozen artifact source: `docs/prototype/stitch-pilot/selected-variant.html`

  **Acceptance Criteria** (agent-executable only):
  - [ ] `test/features/prototype/presentation/prototype_screen_test.dart` exists
  - [ ] the test file contains the exact hero title, supporting sentence, CTA label, and three card titles extracted from `selected-variant.html`
  - [ ] `flutter test test/features/prototype/presentation/prototype_screen_test.dart` initially fails because the prototype screen does not yet satisfy the contract
  - [ ] the initial failing output is behavior-related, not caused by syntax/import/config errors

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Contract test fails for the right reason
    Tool: Bash
    Steps: Write `test/features/prototype/presentation/prototype_screen_test.dart`; run `flutter test test/features/prototype/presentation/prototype_screen_test.dart`.
    Expected: the test fails because the current `/prototype` screen is missing the required artifact-derived content or structure, not because the test file is broken.
    Evidence: .sisyphus/evidence/task-2-prototype-contract-red.log

  Scenario: Artifact extraction leaves placeholders or missing values
    Tool: Bash
    Steps: Grep the new test file for placeholder markers like `TODO`, `TBD`, `PLACEHOLDER`, or repeated empty strings.
    Expected: no placeholder markers remain; all asserted strings are concrete and traceable to `selected-variant.html`.
    Evidence: .sisyphus/evidence/task-2-prototype-contract-error.log
  ```

  **Commit**: YES | Message: `test: define prototype pilot screen contract` | Files: `test/features/prototype/presentation/prototype_screen_test.dart`

- [ ] 3. Replace the prototype placeholder with a Flutter-native pilot scaffold

  **What to do**: Replace `lib/features/prototype/presentation/screens/prototype_screen.dart` with a Flutter-native screen that satisfies the extracted contract. Create `lib/features/prototype/presentation/prototype_tokens.dart` for local colors, radii, spacing, and text style helpers used only by the prototype feature. Create `lib/features/prototype/presentation/widgets/prototype_hero_section.dart` to render the hero title, supporting sentence, and primary CTA. Create `lib/features/prototype/presentation/widgets/prototype_support_card.dart` for the three support cards. The screen must be built using standard Flutter Material widgets only: `Scaffold`, `SafeArea`, `SingleChildScrollView`, `Column`, `Container`, `Text`, and `FilledButton` or `OutlinedButton` as needed. Preserve the existing `Back Home` action somewhere in the screen so the current route smoke remains valid.
  **Must NOT do**: Do not add WebView/HTML rendering; do not introduce Riverpod state unless the chosen artifact contract requires a local toggled selection or other simple state; do not add new packages.

  **Recommended Agent Profile**:
  - Category: `quick` - Reason: single-feature Flutter implementation with clear widget boundaries
  - Skills: [`flutter-expert`, `test-driven-development`] - why needed: keeps the widget tree idiomatic and driven by the failing tests
  - Omitted: [`frontend-design`] - why not needed: the visual direction is already frozen by the Stitch artifact

  **Parallelization**: Can Parallel: NO | Wave 3 | Blocks: 4, 5, 6 | Blocked By: 2

  **References** (executor has NO interview context - be exhaustive):
  - Current target file: `lib/features/prototype/presentation/screens/prototype_screen.dart:6`
  - Navigation source of truth: `lib/routes/app_router.dart:12`
  - Home route still points to prototype via button: `lib/features/home/presentation/screens/home_screen.dart:19`
  - Contract source: `test/features/prototype/presentation/prototype_screen_test.dart`

  **Acceptance Criteria** (agent-executable only):
  - [ ] `lib/features/prototype/presentation/prototype_tokens.dart` exists and contains only local prototype styling tokens
  - [ ] `lib/features/prototype/presentation/widgets/prototype_hero_section.dart` exists
  - [ ] `lib/features/prototype/presentation/widgets/prototype_support_card.dart` exists
  - [ ] `flutter test test/features/prototype/presentation/prototype_screen_test.dart` passes
  - [ ] `flutter test test/smoke/router_smoke_test.dart` passes after the replacement

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Flutter-native prototype screen satisfies the frozen contract
    Tool: Bash
    Steps: Implement the new files; run `flutter test test/features/prototype/presentation/prototype_screen_test.dart`; run `flutter test test/smoke/router_smoke_test.dart`.
    Expected: contract tests pass; existing route smoke still passes; `/prototype` remains reachable from `/` and returns to `/`.
    Evidence: .sisyphus/evidence/task-3-prototype-scaffold.log

  Scenario: Implementation drifts into non-native or dependency-heavy territory
    Tool: Bash
    Steps: Grep the prototype feature for `WebView`, `Html`, `iframe`, `flutter_html`, `riverpod_annotation`, or other banned patterns.
    Expected: none of the banned runtime/rendering patterns or extra package-driven shortcuts are present.
    Evidence: .sisyphus/evidence/task-3-prototype-scaffold-error.log
  ```

  **Commit**: YES | Message: `feat: replace prototype placeholder with flutter pilot layout` | Files: `lib/features/prototype/presentation/**`, no unrelated routes or home-screen changes unless required for smoke continuity

- [ ] 4. Refine responsive behavior for mobile and web without expanding scope

  **What to do**: Tune the prototype layout so the same Flutter screen works cleanly at phone and desktop-web widths. Keep the structure vertical first, but at wider widths allow the three support cards to reflow into a centered `Wrap` or constrained multi-column arrangement only if the tests prove there is no overflow. Keep all styling local to `prototype_tokens.dart`; do not promote tokens into `lib/app.dart`. Add or expand responsive assertions inside `test/features/prototype/presentation/prototype_screen_test.dart` so both `390x844` and `1280x800` continue to pass. If the Stitch artifact uses imagery or decorative elements that would require remote assets, replace them with pure Flutter surfaces, icons, or color blocks and record each replacement in `docs/prototype/stitch-pilot/translation-notes.md`.
  **Must NOT do**: Do not create separate mobile and web screens; do not add custom fonts; do not add remote asset fetching; do not move prototype styling into the global theme.

  **Recommended Agent Profile**:
  - Category: `quick` - Reason: bounded layout refinement with explicit viewport targets
  - Skills: [`flutter-expert`, `test-driven-development`] - why needed: keeps responsive layout changes tied to tests instead of visual guesswork
  - Omitted: [`frontend-design`] - why not needed: the goal is faithful translation within scope, not a redesign

  **Parallelization**: Can Parallel: NO | Wave 3 | Blocks: 5, 6 | Blocked By: 3

  **References** (executor has NO interview context - be exhaustive):
  - Local tokens: `lib/features/prototype/presentation/prototype_tokens.dart`
  - Frozen artifact image: `docs/prototype/stitch-pilot/selected-variant.png`
  - Frozen artifact HTML: `docs/prototype/stitch-pilot/selected-variant.html`
  - Contract tests: `test/features/prototype/presentation/prototype_screen_test.dart`

  **Acceptance Criteria** (agent-executable only):
  - [ ] `flutter test test/features/prototype/presentation/prototype_screen_test.dart --plain-name "renders without overflow at 390x844"` passes
  - [ ] `flutter test test/features/prototype/presentation/prototype_screen_test.dart --plain-name "renders without overflow at 1280x800"` passes
  - [ ] `docs/prototype/stitch-pilot/translation-notes.md` exists and lists every artifact-to-Flutter substitution
  - [ ] `flutter test test/smoke/router_smoke_test.dart` still passes

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Responsive layout holds at phone and desktop widths
    Tool: Bash
    Steps: Run the targeted responsive tests for `390x844` and `1280x800`; run the full prototype test file afterward.
    Expected: no overflow, no exceptions, and the exact contract strings still render.
    Evidence: .sisyphus/evidence/task-4-responsive-polish.log

  Scenario: Stitch artifact requires unsupported assets or fonts
    Tool: Bash
    Steps: Inspect `selected-variant.html` for remote `<img>`, external media, or custom font dependencies; compare against the final Flutter implementation and `translation-notes.md`.
    Expected: unsupported assets are replaced with documented local Flutter-native substitutes; no remote runtime dependencies are introduced.
    Evidence: .sisyphus/evidence/task-4-responsive-polish-error.log
  ```

  **Commit**: YES | Message: `feat: refine prototype responsive behavior` | Files: `lib/features/prototype/presentation/**`, `test/features/prototype/presentation/prototype_screen_test.dart`, `docs/prototype/stitch-pilot/translation-notes.md`

- [ ] 5. Record the Stitch-to-Flutter handoff for future iterations

  **What to do**: Update `README.md` with a concise section titled `Stitch Prototype Pilot` that points to `docs/prototype/stitch-pilot/`. In `docs/prototype/stitch-pilot/translation-notes.md`, record four things: the selected variant id, the exact strings used by the Flutter screen, every visual substitution made during translation, and the reason the implementation stayed Flutter-native instead of using exported HTML directly. Keep this documentation factual and artifact-backed; no generic prose.
  **Must NOT do**: Do not duplicate the full frozen artifact HTML in README; do not turn this into a general design-system guide; do not describe unreached future integrations.

  **Recommended Agent Profile**:
  - Category: `writing` - Reason: small but precise documentation update tied to a concrete implemented artifact
  - Skills: [`code-documenter`] - why needed: keeps the handoff notes specific, maintainable, and evidence-based
  - Omitted: [`doc-coauthoring`] - why not needed: this is a focused implementation-side doc, not a long collaborative proposal

  **Parallelization**: Can Parallel: NO | Wave 4 | Blocks: 6 | Blocked By: 4

  **References** (executor has NO interview context - be exhaustive):
  - README entrypoint: `README.md:1`
  - Frozen artifact docs folder: `docs/prototype/stitch-pilot/`
  - Flutter implementation source: `lib/features/prototype/presentation/screens/prototype_screen.dart`

  **Acceptance Criteria** (agent-executable only):
  - [ ] `README.md` contains a `Stitch Prototype Pilot` section that points to `docs/prototype/stitch-pilot/`
  - [ ] `docs/prototype/stitch-pilot/translation-notes.md` contains the selected variant id, exact screen strings, substitutions, and rationale for native Flutter translation
  - [ ] no README text claims a runtime Stitch dependency exists

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Documentation matches the actual pilot implementation
    Tool: Bash
    Steps: Read `README.md`, `translation-notes.md`, and the prototype screen source; verify the recorded strings and substitutions exist in code.
    Expected: the docs point to the pilot folder, describe the actual selected artifact, and match the implemented screen.
    Evidence: .sisyphus/evidence/task-5-handoff-docs.log

  Scenario: Documentation overstates Stitch integration
    Tool: Bash
    Steps: Grep the docs for claims implying Stitch is a runtime dependency or that HTML is rendered directly in-app.
    Expected: no such claims exist.
    Evidence: .sisyphus/evidence/task-5-handoff-docs-error.log
  ```

  **Commit**: YES | Message: `docs: capture stitch translation notes and verification` | Files: `README.md`, `docs/prototype/stitch-pilot/translation-notes.md`

- [ ] 6. Run the full verification matrix and lock the pilot as complete

  **What to do**: Run the verification commands in this exact order after all code and docs changes are complete: `flutter test test/smoke/router_smoke_test.dart`, `flutter test test/features/prototype/presentation/prototype_screen_test.dart`, `flutter analyze`, `flutter build apk --debug`, `flutter build web`, `flutter devices`, and `timeout 90s flutter run -d chrome --web-port 7357` if Chrome is available. If Chrome is unavailable, use the first Android device returned by `flutter devices` with `timeout 90s flutter run -d <device-id>`. Save command output into `.sisyphus/evidence/` logs.
  **Must NOT do**: Do not claim the pilot is complete without running the full command set fresh; do not skip the run step because tests and builds passed.

  **Recommended Agent Profile**:
  - Category: `quick` - Reason: deterministic verification sweep with no design work remaining
  - Skills: [`verification-before-completion`, `flutter-expert`] - why needed: enforces evidence-before-claims and uses the correct Flutter verification flow
  - Omitted: [`test-driven-development`] - why not needed: this task verifies completion rather than introducing new behavior

  **Parallelization**: Can Parallel: NO | Wave 5 | Blocks: Final Verification Wave | Blocked By: 5

  **References** (executor has NO interview context - be exhaustive):
  - Existing smoke route path: `test/smoke/router_smoke_test.dart:6`
  - Pilot contract test path: `test/features/prototype/presentation/prototype_screen_test.dart`
  - Build outputs: `build/app/outputs/flutter-apk/app-debug.apk`, `build/web/`

  **Acceptance Criteria** (agent-executable only):
  - [ ] `flutter test test/smoke/router_smoke_test.dart` passes
  - [ ] `flutter test test/features/prototype/presentation/prototype_screen_test.dart` passes
  - [ ] `flutter analyze` returns `No issues found!`
  - [ ] `flutter build apk --debug` creates `build/app/outputs/flutter-apk/app-debug.apk`
  - [ ] `flutter build web` creates `build/web/`
  - [ ] `flutter devices` returns at least one runnable target and `timeout 90s flutter run ...` starts without an immediate exception

  **QA Scenarios** (MANDATORY - task incomplete without these):
  ```
  Scenario: Full verification succeeds end to end
    Tool: Bash
    Steps: Run the exact verification sequence in order; capture outputs to `.sisyphus/evidence/`.
    Expected: all commands succeed, build outputs exist, and the chosen run target starts successfully before timeout.
    Evidence: .sisyphus/evidence/task-6-full-verification.log

  Scenario: No runnable target is available
    Tool: Bash
    Steps: Run `flutter devices`; if neither Chrome nor an Android device is available, stop and record the result.
    Expected: the task is reported as environment-blocked, not falsely marked complete.
    Evidence: .sisyphus/evidence/task-6-full-verification-error.log
  ```

  **Commit**: NO | Message: `n/a` | Files: verification only

## Final Verification Wave (4 parallel agents, ALL must APPROVE)
- [ ] F1. Plan Compliance Audit - oracle
  - Scope: compare the implemented repo state against Tasks 1-6 of this plan
  - Inputs: `.sisyphus/plans/stitch-prototype-pilot.md`, `docs/prototype/stitch-pilot/`, `tools/stitch/`, `lib/features/prototype/`, `test/features/prototype/`, `README.md`, `.sisyphus/evidence/`
  - Tooling: `task(subagent_type="oracle")`, `read`, `glob`, `grep`, `bash`
  - Approval Criteria: all required pilot artifacts exist; banned runtime integrations are absent; verification evidence covers Tasks 1-6; the implemented scope remains one `/prototype` pilot

- [ ] F2. Code Quality Review - unspecified-high
  - Scope: inspect the Flutter implementation and dev-only Stitch tooling for correctness and maintainability
  - Inputs: `tools/stitch/*`, `lib/features/prototype/presentation/**`, `test/features/prototype/**`
  - Tooling: `task(category="unspecified-high")`, `read`, `grep`, `bash`
  - Approval Criteria: no unnecessary packages, no unidiomatic HTML-like widget nesting, no unused tokens/widgets, and all tests/analyze still pass

- [ ] F3. Real Manual QA - unspecified-high (+ playwright if UI)
  - Scope: validate the running `/prototype` experience in a browser session
  - Inputs: built/staged app plus the exact strings captured in `translation-notes.md`
  - Tooling: `task(category="unspecified-high")`, `bash` for `timeout 90s flutter run -d chrome --web-port 7357`, and `playwright` if Chrome is available
  - Approval Criteria: browser session loads the app, navigates from Home to Prototype, shows the expected hero/support content, and navigates back without errors or overflow

- [ ] F4. Scope Fidelity Check - deep
  - Scope: ensure the pilot did not turn into a broader Stitch platform integration
  - Inputs: full repo tree, `pubspec.yaml`, `tools/stitch/package.json`, this plan, and the translation docs
  - Tooling: `task(category="deep")`, `glob`, `grep`, `read`, `bash`
  - Approval Criteria: Stitch remains dev-time only; no runtime SDK/MCP usage was introduced; no extra routes or app-wide design-system refactors were added; the pilot remains reversible and local to `/prototype`

## Commit Strategy
- Commit 1: `docs: freeze stitch pilot brief and selected artifact`
- Commit 2: `test: define prototype pilot screen contract`
- Commit 3: `feat: replace prototype placeholder with flutter pilot layout`
- Commit 4: `feat: refine prototype responsive behavior`
- Commit 5: `docs: capture stitch translation notes and verification`

## Success Criteria
- The pilot demonstrates a real Stitch-assisted workflow without adding Stitch to the runtime architecture.
- The selected Stitch artifact is frozen and reproducible from project-local docs and scripts.
- The resulting `/prototype` screen is fully Flutter-native, route-safe, responsive, and verified on both Android build output and web build output.
