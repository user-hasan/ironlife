# Team Responsibilities

IRONLIFE is built locally by two developers. GitHub is the shared catalog/remote only.

## عبدالرحمن الزبيدي — Founder & Technical Project Lead

Owns the technical foundation and management:

- Local Flutter project setup, architecture, and project structure
- Android/iOS configuration (iOS final verification/signing deferred until a Mac + Xcode are available — D8)
- Core dependencies, Riverpod and GoRouter foundations
- Git/GitHub catalog (Milestones, Issues, Labels), task assignment, PR review and technical integration
- Backend decisions and integration foundations (no backend created before the IL-23 decision — D4)
- Data, local storage/sync strategy, testing, releases and quality
- Architecture/development documentation (`ARCHITECTURE.md`, `DEVELOPMENT_GUIDE.md`, `GIT_WORKFLOW.md`, `DEVELOPMENT_PHASES.md`, `PROGRESS_REPORT.md`, `ROADMAP.md`)

Abdulrahman does **not** design application screens or own the visual UI.

## عزام أحمد — UI/UX Designer & Flutter UI Developer

Owns the complete presentation layer:

- Visual identity and Design System (colors, typography, spacing, icons, imagery/motion guidelines)
- All application screen design and Flutter UI implementation
- Reusable visual components, navigation presentation, loading/empty/error states
- Responsive layouts, Arabic RTL / English LTR presentation, accessibility and visual testing
- UI documentation (`UI_DEVELOPMENT_GUIDE.md`)

Azzam works locally and submits through independent task branches/PRs to `main`. He does **not** own core technical infrastructure (routing wiring, providers/data layer, backend, GitHub administration).

## File Ownership (conflict prevention)

| Area | Owner |
|---|---|
| `lib/main.dart`, `lib/app/app.dart`, `lib/app/routes/**`, `lib/core/**`, `lib/app/localization/locale_provider.dart`, `l10n.yaml`, `pubspec.yaml/lock`, `analysis_options.yaml`, `android/**`, `ios/**` configuration, `.github/**`, `supabase/**`, technical docs, technical tests | عبدالرحمن |
| Theme values (`app_colors.dart`, `app_typography.dart`), `lib/features/*/presentation/**`, `lib/features/shared/presentation/**`, `assets/{images,icons,animations,fonts}/**`, UI strings in `arb/app_*.arb`, `docs/UI_DEVELOPMENT_GUIDE.md`, visual tests/evidence | عزام |
| `app_theme.dart` composition, production settings screen, generated files `lib/app/localization/l10n/**`, registering assets/fonts in `pubspec.yaml` | Coordinated, sequential: one owner per PR, never edited in parallel branches; generated localization files are regenerated (`flutter gen-l10n`), never hand-edited |

Rules:

- One Issue = one independent branch from latest `main` = one PR into `main`.
- The `app_router.dart` file is Abdulrahman's: Azzam delivers screens; routes are registered in the integration task.
- ARB source strings are Azzam's (UI copy); the locale/provider wiring is Abdulrahman's.
- Every PR lists touched files and local check evidence; عبدالرحمن reviews all PRs, and عزام visually reviews integration PRs that change screens.
- Foundation placeholder screens (splash/home/settings) are temporary scaffolding, replaced by Azzam's production UI under their feature tasks.
