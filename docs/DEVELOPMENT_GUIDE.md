# Development Guide (Local Setup)

IRONLIFE is **local-first**: each developer clones the repository to their own computer and runs everything locally. GitHub is only the central remote (sharing, branches, PRs, reviews). See [`GIT_WORKFLOW.md`](GIT_WORKFLOW.md).

## Prerequisites (install locally)

- Git
- Flutter **3.47.8 stable** (includes Dart 3.13.7) — verify with `flutter --version` / `flutter doctor`. CI pins this exact version (`.github/workflows/flutter_ci.yml`); use the same version locally so `flutter analyze`/`flutter test` match CI exactly. Upgrade it deliberately as its own PR.
- Android Studio with an Android emulator/SDK (for Android) **or** Xcode on macOS (for iOS)
- GitHub CLI (`gh`) authenticated via `gh auth login` — never store tokens in the repo

## First-Time Setup

```bash
git clone https://github.com/<owner>/ironlife.git
cd ironlife
git switch develop
git pull origin develop

cd apps/mobile
flutter pub get
flutter gen-l10n   # usually also runs via pub get because pubspec has generate: true
```

## Run the App

```bash
cd apps/mobile
flutter devices          # list devices/emulators
flutter run              # run on the default device
flutter run -d <device-id>
```

### Android

- Start an emulator in Android Studio or connect a physical device with USB debugging.
- `flutter run` from `apps/mobile/`.
- Application ID: `com.ironlife.app`. Display name: **IRONLIFE**.

### iOS Build Requirements

- iOS builds **require macOS** with Xcode installed locally (Flutter cannot build iOS on Windows/Linux).
- Open `apps/mobile/ios/Runner.xcworkspace` in Xcode to sign/select your team if needed.
- Bundle ID: `com.ironlife.app`. Supported localizations in `Info.plist`: `en`, `ar`.
- Run with `flutter run -d <ios-simulator-or-device-id>`.

## Everyday Quality Checks

Run from `apps/mobile/` before pushing:

```bash
dart format .
flutter analyze
flutter test
```

CI (`.github/workflows/flutter_ci.yml`) runs the same checks on every PR/push to `main`/`develop`.

## Localization

- Source strings: `lib/app/localization/arb/app_en.arb` (template) and `app_ar.arb`.
- Generated code (committed): `lib/app/localization/l10n/`.
- After editing ARB files: `flutter gen-l10n`, then `dart format .`.
- Arabic is RTL automatically via Flutter localization.

## Theme & Settings (Foundation)

- Colours: `lib/app/theme/app_colors.dart` — black / metallic grey / silver palette.
- Typography: `lib/app/theme/app_typography.dart`.
- Light/dark: `lib/app/theme/app_theme.dart` + `theme_mode_provider.dart` (in-memory for now).
- Language: `locale_provider.dart` (in-memory for now; persistence arrives with the local-storage step).

## Secrets & Local Files

- Never commit `.env*` (except `.env.example`), `local.properties`, keystores, or IDE state — all are git-ignored.
- No API keys exist in the foundation codebase.
