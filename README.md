# Portfolio

A responsive Flutter portfolio website.

## Project structure

```text
lib/
  app/                         App-level page composition
  features/
    about/presentation/        About section and responsive views
    contact/presentation/      Contact section and responsive views
    home/presentation/         Home section and responsive views
    projects/presentation/     Projects section and responsive views
  shared/
    animations/                Reusable animation widgets
    content/                   Static portfolio copy
    services/                  External platform integrations
    theme/                     App theme definitions
    widgets/                   Reusable UI and app bars
```

Keep feature UI inside its feature. Put reusable presentation pieces and app-wide concerns in `shared/`. Add domain or data modules when a feature has logic or data access that belongs there. External integrations should be called through small shared services rather than directly from feature widgets. This repository currently has no server-side backend; if one is introduced, keep it in a separate top-level `backend/` directory.

See [AGENTS.md](AGENTS.md) for project conventions and implementation guidance.

## Development

Use Flutter to get dependencies, run the app, and check the code:

```sh
flutter pub get
flutter run
flutter analyze
flutter test
```
