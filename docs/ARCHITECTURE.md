# Architecture

## Style: Modular Monolith

IRONLIFE starts as a **modular monolith**: one Flutter app (`apps/mobile`) organized into a thin app shell, shared core services, and feature modules that can grow independently without premature micro-service/network boundaries.

```text
apps/mobile/lib/
├── main.dart            # bootstrap only (binding + ProviderScope)
├── app/                 # app shell: routes, theme, localization, root widget
│   ├── app.dart
│   ├── routes/
│   ├── theme/           # colours, typography, light/dark themes, theme provider
│   └── localization/    # ARB sources, generated localizations, locale provider
├── core/                # shared infrastructure (no feature logic)
│   ├── network/         # future API/Supabase client wiring
│   ├── storage/         # future Drift/SQLite local storage & sync
│   ├── errors/          # future centralized error types/handling
│   ├── constants/
│   └── utils/
└── features/            # one folder per feature (see below)
```

## Feature Modules

Planned features (folders exist; **not implemented yet**): `auth`, `onboarding`, `home`, `exercises`, `workouts`, `nutrition`, `progress`, `profile`, `ai_coach`, `community`, `trainers`, `subscriptions`, plus `shared` (already used for the foundation splash/settings screens).

When a feature is actually built, structure it as needed — do not pre-create empty layer files:

```text
features/<name>/
├── presentation/   # widgets/screens, consumes domain via providers
├── domain/         # entities, repository contracts, use cases (business rules)
└── data/           # DTOs, remote/local data sources, repository implementations
```

Rules:

- Business logic lives outside widgets; screens stay declarative.
- Dependencies point inward: presentation → domain → data implementations.
- Cross-feature communication goes through domain contracts or `core/`, never feature-to-feature widget imports.

## Foundation Choices

| Concern | Choice | Notes |
|---|---|---|
| State management | Riverpod (`flutter_riverpod`) | Providers in `app/` (theme, locale, router) now; feature providers later. |
| Navigation | `go_router` | Single `GoRouter` in `app/routes/app_router.dart`; initial route is the splash screen. |
| Theme | Material 3, central palette | Black / metallic grey / silver in `app/theme/app_colors.dart`; light + dark supported. |
| Localization | Flutter `gen_l10n` + ARB + `intl` | English (LTR) and Arabic (RTL); generated files committed under `app/localization/l10n/`. |
| Settings | In-memory foundation providers | Theme/locale switching works for evaluation; persistence is a later storage step. |

## Future Integrations (documented, not installed)

- **Supabase / PostgreSQL**: backend data, auth, storage, edge functions. Placeholder folders in repo-root `supabase/` (`migrations/`, `functions/`, `tests/`). No Supabase SDK or project exists yet; add the dependency only when the first backend feature is implemented, wiring it under `core/network/`.
- **Drift + SQLite**: local-first storage and offline sync under `core/storage/`. Not installed yet.
- **Crash reporting**: Sentry or Crashlytics later; initialize from `main.dart` bootstrap only when keys (via secure config, never committed) are available.
- **Admin web**: `apps/admin_web/` is a placeholder README only; no Next.js (or other) project is created in the foundation phase.

## Responsive & Safe-Area Conventions

- Foundation screens use `SafeArea` and a centred `ConstrainedBox(maxWidth: AppConstants.maxContentWidth)` so layouts behave on small phones and larger screens.
- Avoid oversized elements and exaggerated spacing; prefer theme spacing/text styles.

## Repository Layout

```text
ironlife/
├── apps/mobile/     # Flutter app (the only runnable code today)
├── apps/admin_web/  # placeholder
├── supabase/        # placeholder (migrations/functions/tests)
├── docs/
└── .github/         # CI workflow + templates
```

The Flutter project that Android Studio created was **moved** (not recreated) to `apps/mobile/`, preserving its Android and iOS configuration. Application/bundle ID unified to `com.ironlife.app`.
