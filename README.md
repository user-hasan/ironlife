# IRONLIFE

**Smart Fitness & Training Platform**

IRONLIFE is a mobile platform for workouts, bodybuilding, nutrition, and progress tracking. The mobile app is built with Flutter and Dart for Android and iOS.

> **Current status:** project foundation only. Feature modules (auth, exercises, workouts, nutrition, progress, subscriptions, …) are planned and their folders exist, but those features are **not implemented yet**.

## Local-First Development

IRONLIFE is a **local-first** project:

- Every developer clones the repository and works on their own computer, device, or emulator.
- GitHub is only the central remote for version control, code sharing, branch management, pull requests, and code reviews.
- No shared cloud IDE, remote desktop, or GitHub Codespaces environment is used for development.

See [`docs/GIT_WORKFLOW.md`](docs/GIT_WORKFLOW.md) for the exact synchronization workflow.

## Main Goals

- Deliver a consistent Android + iOS training experience.
- Keep the codebase modular so features can be built by a team in parallel.
- Support Arabic (RTL) and English (LTR) from the foundation.
- Prepare clean integration points for Supabase (PostgreSQL backend) and local-first storage (Drift/SQLite) in later phases — these are **not integrated yet**.

## Technology Stack

| Area | Technology |
|---|---|
| Mobile app | Flutter + Dart |
| State management | Riverpod |
| Navigation | go_router |
| Localization | Flutter localization (`flutter_localizations`, `intl`, ARB files) |
| Backend (later) | Supabase / PostgreSQL |
| Local storage & sync (later) | Drift + SQLite |
| Tests | Flutter Test |
| CI | GitHub Actions |
| Crash reporting (later) | Sentry or Crashlytics |

## Project Structure

```text
ironlife/
├── apps/
│   ├── mobile/       # Flutter app (Android + iOS)
│   │   ├── android/
│   │   ├── ios/
│   │   ├── assets/   # images, icons, animations, fonts
│   │   ├── lib/
│   │   │   ├── main.dart
│   │   │   ├── app/        # routes, theme, localization
│   │   │   ├── core/       # network, storage, errors, constants, utils
│   │   │   └── features/   # auth, home, exercises, workouts, ...
│   │   └── test/
│   └── admin_web/    # placeholder only (no web app yet)
├── supabase/         # placeholder folders only (no Supabase project yet)
├── docs/
├── .github/
│   ├── workflows/
│   └── ISSUE_TEMPLATE/
├── .gitignore
└── README.md
```

See [`docs/ARCHITECTURE.md`](docs/ARCHITECTURE.md) for design decisions.

## Setup Instructions

Prerequisites: [Flutter (stable)](https://docs.flutter.dev/get-started/install) installed locally, plus Android Studio / Xcode as applicable. See [`docs/DEVELOPMENT_GUIDE.md`](docs/DEVELOPMENT_GUIDE.md) for the full guide.

```bash
# 1. Clone on your own machine and enter the repository
git clone https://github.com/<owner>/ironlife.git
cd ironlife

# 2. Always sync with develop before starting new work
git switch develop
git pull origin develop

# 3. Install mobile dependencies (run inside the Flutter app folder)
cd apps/mobile
flutter pub get
```

## How to Run (Android)

```bash
cd apps/mobile
flutter run            # uses a connected device or running emulator
# or: flutter run -d <device-id>   (see `flutter devices`)
```

## iOS Build Requirements

iOS builds require **macOS** with Xcode (and CocoaPods via Flutter tooling) installed locally:

```bash
cd apps/mobile
flutter run -d <ios-device-or-simulator-id>
```

iOS builds cannot be produced on Windows.

## Git Workflow (Summary)

- `main` — stable, protected, production-ready only.
- `develop` — integration branch for the team.
- `feature/*`, `fix/*` — work branches, always from `develop`.
- Conventional Commits, Pull Requests into `develop`, code review before merge.

Full commands: [`docs/GIT_WORKFLOW.md`](docs/GIT_WORKFLOW.md).

## Current Development Status

- ✅ Repository structure and Flutter foundation (Riverpod, go_router, Material 3 theme, EN/AR localization, splash + placeholder home + foundation settings).
- ✅ Automated checks: `dart format`, `flutter analyze`, `flutter test`, GitHub Actions CI.
- ⏳ Feature modules, Supabase backend, Drift local storage, admin web: **planned, not implemented**.
