# Repository guidance

## Project

This repository is a Flutter portfolio website. Preserve its existing content, visual design, responsive behavior, and interactions unless the task explicitly asks to change them. The app currently has Flutter client code; do not assume a server-side backend exists.

## Structure and boundaries

- Keep Flutter application code under `lib/` and group related code by feature and responsibility.
- Prefer lowercase `snake_case` directory and Dart file names.
- Keep widgets and screens focused on presentation. Put reusable UI in clearly named shared locations and keep feature-specific UI close to its feature.
- Keep domain/application logic independent from Flutter widgets and concrete data sources when that logic exists.
- Place API, persistence, and other external integrations behind small interfaces and dedicated implementations. Avoid putting data access in widgets.
- Add a top-level `backend/` only if this repository gains actual server-side code. Do not create empty backend folders or treat Flutter client integrations as server code.
- Use patterns such as repositories or dependency injection when they address a real coupling or testing need; avoid adding layers and abstractions without a clear benefit.
- Keep constants, theme/color definitions, navigation, and animations in appropriately named modules. Avoid growing catch-all files.
- Do not edit generated files such as `lib/generated_plugin_registrant.dart` by hand.

## Dart and Flutter conventions

- Follow the existing Dart SDK constraints and package versions in `pubspec.yaml` unless a task requires changing them.
- Prefer small, single-purpose widgets and methods; use `const` constructors where practical.
- Use descriptive names and explicit types where they improve clarity. Keep imports tidy and remove unused code when changing a file.
- Preserve accessibility and responsive behavior across phone and desktop layouts.
- Keep dependencies minimal and update `pubspec.yaml` only when needed for the requested work.

## Changes and verification

- Make focused changes and update imports and call sites when moving or renaming code.
- Add or update tests when behavior or testable logic changes.
- For code changes, use the relevant project checks, typically `flutter analyze` and `flutter test`, and report any checks that could not be run.
- Do not claim verification that was not performed.
