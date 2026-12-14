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

Backend direction is gated by an explicit decision task (IL-23) before any real data integration; no backend project exists yet.

- **Backend (decision pending)**: PostgreSQL-class backend for data/auth/storage is the direction, with Supabase as the **first candidate to evaluate** (cost, security, scalability, developer access — decision D4), not a preconcluded choice. Placeholder folders in repo-root `supabase/` (`migrations/`, `functions/`, `tests/`) stay empty until that decision is approved. The decision must settle: auth methods/sessions, data model & content ownership, access rules (RLS), media storage, environments/secrets, backups/retention, and privacy/export/deletion behavior (JSON export initially; deletion of personal data; backup-retention wording must match the chosen provider — no unguaranteed promises, D9).
- **Local storage & sync (decision pending, IL-24)**: offline behavior, conflict resolution, and migrations must be decided before integrations persist user data. Drift/SQLite under `core/storage/` is a candidate only; not installed.
- **Content management (V1.0)**: structured data files with controlled import/publish for exercises/foods — deliberately **not** a full Admin Web in V1.0 (D5); `apps/admin_web/` remains a placeholder README and is reconsidered in V1.1+. Content follows a collect → enter → specialist-review → publish pipeline: خالد مقبل (fitness domain) will review nutrition/training content accuracy before publish once he has joined — until then the publish gate stays closed (no nutrition/training content is published without qualified domain review); values are approximate where preparation differs, and competitor media is never copied without a licence.
- **Crash reporting**: Sentry or Crashlytics later; initialize from `main.dart` bootstrap only when keys (via secure config, never committed) are available.
- **iOS**: configuration support is preserved from the start; final iOS verification/signing happens on macOS + Xcode when available (D8) — never claim it done without that environment.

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
└── .github/         # Issue/PR templates (no CI workflows in the current stage — D2)
```

The Flutter project that Android Studio created was **moved** (not recreated) to `apps/mobile/`, preserving its Android and iOS configuration. Application/bundle ID unified to `com.ironlife.app`.

## Ownership Boundaries (summary)

Technical foundation, routing/provider wiring, platform config, backend/data and releases: عبدالرحمن الزبيدي. Visual identity, Design System values and every `presentation/` screen/component: عزام أحمد. Full rules: `TEAM_RESPONSIBILITIES.md`.
