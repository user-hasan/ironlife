# Roadmap

> Honest status: the technical foundation exists locally; features are planned, not built. This roadmap is the approved direction (decisions D1–D10). Detail: `DEVELOPMENT_PHASES.md`.

## Foundation (implemented; IL-01 correction merged)

- [x] Flutter project preserved and moved to `apps/mobile/` (Android + iOS intact, ID `com.ironlife.app`); iOS final verification deferred until macOS/Xcode (D8)
- [x] Modular monolith structure (`app/`, `core/`, `features/`); Riverpod + go_router + Material 3 (light/dark)
- [x] EN/AR localization scaffold (ARB + `gen_l10n`); theme/locale in-memory (persistence later)
- [x] Placeholder splash/home/settings screens; widget tests; local `flutter analyze` clean at foundation time
- [x] IL-01 correction merged into `main`: this documentation set, TARAWAH `main`-based workflow, removal of the GitHub Actions workflow (D2); `develop` preserved frozen, PR #1 closure per D1 remains a separate pending lead decision

## V0.1 — Prototype

Design System + shared UI components (عزام) and clickable prototype screens for onboarding, auth, sport profile, home, exercise library, workout plans/session — mock data only, no backend.

## V0.5 — Private Alpha

Backend decision gate first (IL-23: Supabase evaluated as first candidate on cost/security/scale/access — D4; no backend project before that decision), local-storage/sync strategy (IL-24), then real accounts, sport profile, exercise library, workout logging, nutrition (calories/macros, food search & logging), weight/measurements and basic progress for a closed alpha group. Domain correctness (BMR/TDEE assumptions, food/exercise content, progress indicators) requires qualified domain review before publish/acceptance — the content publish gate stays closed until such review is available; عزام أحمد will be the named backup execution member once joined, including transferred domain/content tasks (see `TEAM_PERFORMANCE_AND_BACKUP_POLICY.md`).

## V0.9 — Closed Beta

Complete the V1.0 scope in beta: privacy center & real account deletion with JSON data export (D9 — backup retention documented per chosen provider, no unguaranteed promises), basic content management via structured data files + controlled import/publish (no full Admin Web in V1.0 — D5), EN/AR + accessibility/visual QA, technical QA, iOS verification on macOS.

## V1.0 — Public Release

Accounts & sport profile • exercise library • workout programs & sessions • exercise logging & basic progress • calories & macros • food search & logging • weight & body measurements • basic content management • privacy & account deletion. **Not in V1.0:** AI Coach, Community, Trainers, Subscriptions (V2.0); clubs/devices/health integrations (V3.0); water tracking (V1.1 — D6).

## V1.1–V1.5 — Enhancements

Water tracking, advanced analytics/reports, meal plans, program templates, export/share, full Admin Web, performance and sync improvements — scoped per minor release.

## V2.0 — AI & Ecosystem

AI Coach, Community, Trainers, Subscriptions — each with its own safety/cost/moderation/payment decisions after V1.x stabilizes.

## V3.0 — Clubs, Devices, Health & Expansion

Clubs/gyms, wearables/devices, HealthKit/Health Connect integrations, additional locales/markets.

Delivery: local work → `feature/IL-XX-<slug>` branch → PR into `main` → lead review → merge (see `GIT_WORKFLOW.md`). Version number in `pubspec.yaml` stays unchanged until the actual release-preparation tasks (D10).
