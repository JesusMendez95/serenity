# Serenity Project History, Plans, Architecture, and Tech Stack

## Purpose

This document is the end-to-end reference for the `serenity` project as it exists today. It covers:

- every serenity-specific plan that was created and where it lives
- the lifecycle from initial request through planning, implementation, and verification
- the current application architecture and file layout
- the current tech stack, including framework, packages, platform targets, and notable defaults
- the current limitations and intentional omissions of the starter

This is a code-grounded document. It reflects the current `serenity` repository state plus the saved planning artifacts that were created for this project.

## Executive Summary

`serenity` is a lightweight Flutter starter designed for rapid prototyping on Android and web. It uses:

- Flutter for the app runtime and platform integration
- Riverpod for top-level dependency and state container wiring
- GoRouter for navigation
- a feature-oriented directory layout under `lib/features`
- smoke tests to verify boot and route behavior

At the moment, the project is intentionally small. It has two screens, two routes, two smoke tests, and no backend, persistence, auth, code generation, or production infrastructure.

## Plan Inventory

### Unique serenity plans found

There is currently one unique serenity-specific plan:

1. `flutter-antigravity-starter.md`

### Current stored copy

The active saved plan now lives at:

- `/home/vincent/.sisyphus/plans/flutter-antigravity-starter.md`

During project work, a duplicate workspace-local copy existed temporarily under `serenity/.sisyphus/plans/`, but the intended end state is a single active copy in the home-level `.sisyphus` directory.

### Non-serenity planning artifacts found but excluded

- `/home/vincent/.sisyphus/drafts/google-adk-opencode.md`

That draft is unrelated to `serenity` and is not part of this project history.

## Start-to-End Project History

### 1. Initial request

The project started from a request to create a new Flutter project while working inside Antigravity. The intent was not to add Flutter to an existing codebase, but to bootstrap a new app in the `serenity` workspace.

### 2. Discovery phase

The workspace was inspected and treated as a greenfield directory. The planning phase established these core assumptions:

- the project should be prototype-first rather than production-hardened
- the initial platform targets should be Android and web
- the starter should use Riverpod and GoRouter
- the project should stay intentionally small and avoid copying patterns from unrelated codebases
- `mindlab` was explicitly excluded from scope and from architectural influence

### 3. Planning phase

The main project plan, `flutter-antigravity-starter.md`, was created to define a strict implementation path. The plan breaks the work into six major phases:

1. scaffold the Flutter app in place
2. establish git hygiene and ignore local planning artifacts
3. add only the required dependencies
4. implement the app shell with a failing-then-passing smoke test
5. implement routing with a failing-then-passing route smoke test
6. document the Antigravity workflow and run a full verification matrix

The plan also includes guardrails:

- no Firebase, auth, persistence, localization, or code generation
- no extra Flutter targets beyond Android and web
- no nested app generation
- no expansion beyond a tiny two-route starter

### 4. Plan review and hardening

The plan was reviewed and tightened during planning. The major review outcomes were:

- the package identity was locked to `dev.vincent.serenity`
- the route proof was constrained to exactly two routes: `/` and `/prototype`
- a hard stop was added for the non-empty-root edge case
- the plan was corrected to reflect that `flutter create --empty` does not generate `test/widget_test.dart`
- the final verification wave was made executable instead of aspirational

### 5. Plan relocation

The plan was moved to `~/.sisyphus/plans/` on request. A duplicate workspace-local copy existed briefly during follow-up work, but the intended and current stored location is the home-level `.sisyphus` plan path.

### 6. Implementation phase

The implementation followed the general plan shape, but with one important deviation:

- the code was built and verified
- git initialization and commits were not performed

That deviation was intentional. The plan described a commit strategy, but the live execution respected the rule that commits should not be created without an explicit user request.

### 7. Verification phase

The implemented starter was verified with the following outcomes:

- `flutter analyze` passed cleanly
- `flutter test` passed the smoke suite
- `flutter build apk --debug` produced an Android debug APK
- `flutter build web` produced a web build
- `flutter run -d chrome --web-port 7357` launched successfully

## Plan-to-Implementation Mapping

### Plan: Scaffold a prototype-first starter

Planned outcome:

- create a minimal Flutter app in place
- keep Android and web only
- avoid generated sample complexity

Implemented outcome:

- the app was scaffolded directly in the `serenity` root
- Android and web are present
- iOS, Linux, macOS, and Windows are absent
- the project remains small and starter-focused

### Plan: Add only Riverpod and GoRouter

Planned outcome:

- keep runtime dependencies minimal

Implemented outcome:

- `flutter_riverpod` was added
- `go_router` was added
- no codegen packages were added
- no backend or storage packages were added

### Plan: Prove behavior with smoke tests

Planned outcome:

- boot smoke test
- route smoke test

Implemented outcome:

- `test/smoke/app_boot_smoke_test.dart` verifies root boot behavior
- `test/smoke/router_smoke_test.dart` verifies route navigation from home to prototype and back

### Plan: Document Antigravity workflow

Planned outcome:

- record exact operator prompts and verification steps in `README.md`

Implemented outcome:

- `README.md` includes a four-step Antigravity prompt pack
- `README.md` includes the project verification sequence

### Plan: Initialize git and commit incrementally

Planned outcome:

- initialize git
- ignore `.sisyphus/`
- create a sequence of green-state commits

Implemented outcome:

- not executed

Reason:

- no explicit request was made to initialize git or create commits

## Current Architecture

## Architectural Style

The current application uses a very small feature-oriented Flutter architecture:

- `lib/main.dart` owns process bootstrapping
- `lib/app.dart` owns root app composition and router injection
- `lib/routes/app_router.dart` owns route definitions and router creation
- `lib/features/...` owns screen-level feature UI
- `test/smoke/...` owns high-level behavior checks

This is not a layered enterprise architecture. It is a minimal starter architecture designed to be easy to extend without bringing in unnecessary abstractions too early.

## Runtime Flow

### Bootstrap

Application startup begins in `lib/main.dart`.

Observed flow:

1. Flutter starts in `main()`
2. `ProviderScope` is created as the top-level Riverpod container
3. `SerenityApp` is passed to `runApp`

This means Riverpod is available application-wide from the first frame, even though the current starter only uses Riverpod for router provisioning.

### Root app composition

`lib/app.dart` defines `SerenityApp` as a `ConsumerWidget`.

Observed responsibilities:

- read `appRouterProvider`
- configure `MaterialApp.router`
- set the application title to `Serenity`
- disable the debug banner
- define a basic Material 3 theme with a teal seed color

Architecturally, `SerenityApp` acts as the bridge between the dependency container and the UI shell.

### Routing

`lib/routes/app_router.dart` centralizes route configuration.

Observed routing model:

- route constants are grouped in `AppRoutes`
- the router is exposed through a Riverpod `Provider<GoRouter>`
- the initial location is `/`
- the route table is flat and contains exactly two `GoRoute` entries

Current route map:

- `/` -> `HomeScreen`
- `/prototype` -> `PrototypeScreen`

There are no nested shells, redirects, guards, auth gates, or deep-link handling rules at this stage.

### Feature layer

The feature layer currently has two small UI features.

#### Home feature

Path:

- `lib/features/home/presentation/screens/home_screen.dart`

Responsibilities:

- render the primary landing screen
- display the project starter status text
- expose a single action to navigate to the prototype route

Visible UI elements:

- `Serenity Home`
- `Prototype starter ready.`
- `Open Prototype`

#### Prototype feature

Path:

- `lib/features/prototype/presentation/screens/prototype_screen.dart`

Responsibilities:

- render the secondary demonstration screen
- provide the simplest possible return path to home

Visible UI elements:

- `Prototype Screen`
- `Back Home`

### Testing layer

The project currently uses smoke tests rather than broad unit or integration coverage.

#### Boot smoke test

Path:

- `test/smoke/app_boot_smoke_test.dart`

Behavior covered:

- the app can be pumped under `ProviderScope`
- the home screen renders as the initial experience
- the expected starter text is visible

#### Router smoke test

Path:

- `test/smoke/router_smoke_test.dart`

Behavior covered:

- the home screen shows the route action
- tapping `Open Prototype` navigates to the prototype screen
- tapping `Back Home` returns to the home screen

### Platform layer

The platform layer is still mostly generated Flutter scaffold code.

#### Android

Observed configuration:

- namespace: `dev.vincent.serenity`
- applicationId: `dev.vincent.serenity`
- Kotlin Android host app
- Java 17 source and target compatibility
- Flutter Gradle plugin integration

Observed entry point:

- `android/app/src/main/kotlin/dev/vincent/serenity/MainActivity.kt`

The Android host remains fully scaffold-generated aside from the package identity.

#### Web

Observed configuration:

- generated Flutter web scaffold under `web/`
- application can be launched in Chrome using Flutter's standard debug workflow

The web layer is currently default scaffold output plus the app bundle produced from `lib/main.dart`.

## Current Directory Structure

```text
serenity/
  android/
  docs/
    serenity-project-history-and-architecture.md
  lib/
    app.dart
    main.dart
    routes/
      app_router.dart
    features/
      home/presentation/screens/home_screen.dart
      prototype/presentation/screens/prototype_screen.dart
  test/
    smoke/
      app_boot_smoke_test.dart
      router_smoke_test.dart
  web/
  README.md
  analysis_options.yaml
  pubspec.yaml
  pubspec.lock
```

## Current Tech Stack

## Toolchain

Observed SDK/runtime versions:

- Flutter `3.41.4`
- Dart `3.11.1`
- DevTools `2.54.1`

## Application Framework

- Flutter SDK
- Material 3 UI through Flutter's Material library

## State and Dependency Wiring

- `flutter_riverpod` `2.6.1`

Current use:

- provide the router through a top-level provider
- make `SerenityApp` reactive to provider-backed configuration

The project does not yet use Riverpod notifiers, async providers, or domain state containers.

## Navigation

- `go_router` resolved at `16.3.0`

Current use:

- flat route table
- declarative route ownership in a single router file
- direct navigation from buttons with `context.go(...)`

## Testing

- `flutter_test`
- smoke-style widget testing
- no integration test harness yet
- no golden tests
- no unit test modules beyond the two smoke tests

## Linting and Static Analysis

- `flutter_lints` `6.0.0`
- `analysis_options.yaml` includes `package:flutter_lints/flutter.yaml`

This means the project currently uses Flutter's standard lint baseline without custom analyzer rules.

## Android Build Stack

- Android application plugin
- Kotlin Android plugin
- Flutter Gradle plugin
- Java 17 compatibility

## Web Build Stack

- Flutter web build output under `build/web`
- Chrome-based debug run path validated during execution

## What the Project Intentionally Does Not Have Yet

The current starter intentionally excludes:

- repository and service layers
- persistence or local database support
- authentication
- remote API clients
- environment configuration management
- analytics and telemetry
- code generation
- localization
- CI/CD configuration
- git history and commit structure

These are not omissions caused by incomplete execution. They are part of the current scope boundary.

## Observed Gaps Between Planning and Current Repository State

### Plan storage canonicalization

The canonical stored copy is the one in `~/.sisyphus/plans/`. A duplicate workspace-local copy was removed so the plan history no longer has competing active locations.

### Missing git initialization

The implementation plan expected repo initialization and incremental commits. The current repository state does not reflect that part of the plan.

### Evidence directory not preserved as a project artifact

The plan described `.sisyphus/evidence/...` outputs as a place for per-task evidence capture. The project was verified through command execution, but that evidence structure is not currently present as part of the repository tree.

## Recommended Interpretation of the Current Baseline

The current codebase should be understood as:

- a verified starter, not a full application
- a clean base for adding real features
- a consciously constrained architecture rather than an unfinished production design

In practical terms, the project is ready for the next feature as long as future work preserves the same discipline:

- keep feature additions modular under `lib/features`
- register navigation centrally in `lib/routes/app_router.dart`
- add behavior first through smoke or widget tests when possible
- only introduce new infrastructure once a concrete feature requires it

## Suggested Next Documentation Updates

As the project grows, this document should be expanded with:

- a feature inventory section
- a route catalog section
- state ownership documentation once more providers are introduced
- data flow and side-effect documentation once APIs or persistence are added
- a deployment and release section once CI/CD or store packaging is introduced

## Bottom Line

`serenity` currently has one unique project plan, one implemented prototype-first Flutter starter, and a very small but coherent architecture. The plan history and the codebase are aligned on the main technical decisions: Flutter, Android + web, Riverpod, GoRouter, and smoke-test verification. The biggest remaining architectural truth is that this is still a starter skeleton, and its current strength comes from staying intentionally small.
