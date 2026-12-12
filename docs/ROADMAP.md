# Roadmap

> Status is honest: only the foundation phase is implemented. Everything below the foundation is planned, not built.

## Phase 0 — Foundation ✅

- [x] Flutter project preserved and moved to `apps/mobile/` (Android + iOS intact)
- [x] Modular monolith structure (`app/`, `core/`, `features/`)
- [x] Riverpod + go_router + Material 3 theme (light/dark, black/metallic/silver palette)
- [x] English/Arabic localization (ARB + `gen_l10n`, RTL for Arabic)
- [x] Splash screen, placeholder home screen, foundation settings (theme/language, in-memory)
- [x] `flutter analyze` clean, widget tests, GitHub Actions CI
- [x] Git / GitHub workflow documented (local-first), `main` + `develop` branches

## Phase 1 — Product MVP (planned, not implemented)

- [ ] Auth (sign-in/up, session handling) — backend decision required first
- [ ] Onboarding flow
- [ ] Exercises library
- [ ] Workouts (create/track sessions)
- [ ] Profile

## Phase 2 — Data & Sync (planned, not implemented)

- [ ] Supabase project (PostgreSQL schema, RLS, edge functions) under `supabase/`
- [ ] Drift/SQLite local storage + offline sync under `core/storage/`
- [ ] Persist theme/locale preferences

## Phase 3 — Depth (planned, not implemented)

- [ ] Nutrition tracking
- [ ] Progress charts/history
- [ ] Trainers, community, AI coach, subscriptions
- [ ] Admin web (`apps/admin_web/`)
- [ ] Crash reporting (Sentry/Crashlytics)

Each phase lands via `feature/*` branches → PR into `develop` → release PR `develop` → `main` (see `GIT_WORKFLOW.md`).
