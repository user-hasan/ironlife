# Progress Report

Last updated: PR #2 merged into `main`; GitHub catalog created (IL-04 — remains open until this governance update merges); team-governance documents updated locally for the lead to commit/push/review. عزام أحمد has not joined yet; عبدالرحمن الزبيدي is currently the sole active member preparing foundations. Development is local-first; GitHub is the catalog/remote only. No GitHub Actions in the current stage.

## Implemented (foundation, pre-existing)

- Flutter project preserved and moved to `apps/mobile/` (Android + iOS intact; ID `com.ironlife.app`). iOS final verification is deferred until macOS + Xcode are available (D8) — not claimed as done.
- Modular monolith scaffold: `app/` (routes/theme/localization), `core/`, `features/`; Riverpod + go_router + Material 3 light/dark themes.
- EN/AR localization scaffold (ARB + `gen_l10n`); theme/locale preferences still in-memory (persistence is a later integration task).
- Placeholder foundation screens (splash, home, settings) — scaffolding to be replaced by عزام أحمد's production UI per feature.
- Placeholder folders only for future areas (`supabase/`, `apps/admin_web/`, feature modules): no backend, admin web, or feature logic exists yet, and none is claimed.

## IL-01 — Foundation workflow & documentation correction (completed — merged via PR #2)

Branch was `feature/IL-01-foundation-workflow-correction` → merged into `main` via PR #2.

- Corrected the eight project documents: `ARCHITECTURE.md`, `DEVELOPMENT_GUIDE.md`, `GIT_WORKFLOW.md`, `ROADMAP.md` (corrected) and `TEAM_RESPONSIBILITIES.md`, `DEVELOPMENT_PHASES.md`, `PROGRESS_REPORT.md`, `UI_DEVELOPMENT_GUIDE.md` (created); plus `README.md` summary and the PR template.
- Workflow is now TARAWAH-style: sync latest `main`, one dedicated branch per Issue, PR into `main`, lead review. `develop` is preserved frozen (not used/merged/deleted).
- Removed `.github/workflows/flutter_ci.yml` (D2): no GitHub Actions in the current stage; checks are local.
- Approved decisions recorded: D1 PR #1 disposition, D4 Supabase-first-candidate evaluation (no backend before IL-23), D5 file-based basic content management for V1.0, D6 water tracking deferred to V1.1, D7 no assignees/dates yet, D9 JSON export + real deletion with provider-dependent backup wording, D10 version number untouched for now.
- PR #1 (`develop → main`) was not merged or closed by IL-01 (now merged). Per D1, closing PR #1 without merging remains a separate pending lead decision, after confirming no useful documentation is lost.

## Local verification for IL-01

Run in `apps/mobile/` on the IL-01 branch:

- `flutter pub get` — OK
- `dart format --set-exit-if-changed .` — OK (16 files, 0 changed)
- `flutter analyze` — **No issues found**
- `flutter test` — **All tests passed (2/2)**

No Dart code was changed by IL-01 (documentation/workflow only), so formatting/analysis/test results reflect the unchanged foundation code.

## Catalog & governance update (after IL-01 merge)

- Product reference read in full: `IronLife_Project_Report_AR_Final.pdf` (25 pages) and compared with the approved roadmap/decisions D1–D10. Material differences resolved in favor of the newer project decisions: no mandatory `develop`/CI workflow (PDF proposed staging+CI), V1.0 split into V0.1/V0.5/V0.9/V1.0, basic file-based content management instead of a full Admin Web in V1.0, water deferred to V1.1, Supabase treated as first candidate to evaluate (no project before IL-23), and the proposed separate domain-specialist role was later cancelled with its tasks transferred to Azzam (PDF roles were proposals, including a contradictory "2 developers" summary vs the named team).
- GitHub catalog created on `user-hasan/ironlife`: **11 Milestones** (MS-01…MS-11), **24 project Labels** created (member/type/priority/status/role/backup/contribution; GitHub defaults untouched), **50 Issues IL-01…IL-50** (GitHub #3–#52). Assignees reflect verified accounts (`user-hasan` for Abdulrahman, `azam-az` for Azzam; the cancelled domain role's tasks were transferred to Azzam); real names, backup owner, reviewer, dependencies, branch, acceptance criteria and the 100-point evaluation rule are written in every Issue body.
- Distribution (planned role for Azzam, effective upon joining — he has not joined yet): عبدالرحمن الزبيدي technical primary (foundation/backend/integration/testing/releases), عزام أحمد UI primary (26 Issues) plus transferred IL-26 and domain/content tasks (27 primary assignments) and named Backup Execution Owner on non-UI Issues. Policy: `TEAM_PERFORMANCE_AND_BACKUP_POLICY.md` (local update pending lead commit/push/PR).
- Transparency: this governance document update is prepared **locally only** on branch `feature/IL-04-github-catalog-governance`; the lead personally commits, pushes and merges per protocol. Nothing here claims the updated docs are on `main` until that happens.

## Approved design & pre-execution decisions (2026-12-20)

Adopted from the IRONLIFE V1 49-screen reference board (RED & BLACK) before execution starts; Issue bodies IL-05…IL-08, IL-11…IL-22, IL-33, IL-35, IL-37, IL-38, IL-43, IL-44 carry the per-screen reference:

1. Design tokens/typography are extracted from the original design source (not eyeballed from the poster); Arabic font family and licence are decided in IL-06.
2. V1 is dark-first (RED & BLACK); the light theme from the foundation scaffold stays unpolished/future-facing per screen 31.
3. Exercise videos follow the approved hybrid format: short muted HLS streams (10–20s, 240p/360p) + light WebP posters + lightweight offline alternative + bounded evictable cache; nothing bundled in the app package; external source links only where licensed/permitted. Original/licensed production via the content pipeline (IL-42); hosting only after IL-23/IL-25.
4. Anatomy/hero imagery is produced or licensed originally in IL-08 — poster screenshots are references, never app assets.
5. Nutrition and detailed measurement screens are not in the board: Azzam designs them later by extending the same system (IL-33/IL-35); no claim that the board covers them.
6. English LTR mirrors are designed in IL-43 starting with the main tabs/core screens, then the rest.
7. The project icon/logo source files are delivered under IL-08 and placed in the repo then; the reference board image itself is not an app asset.
8. PR #53 (this governance update) is merged by the lead personally; PR #1 closure without merging (D1) is a separate lead decision.
9. Screens 34–49 are one detail/video pattern pair sampled on seven exercises — implemented once, driven by content, not sixteen bespoke screens.
10. Execution order: IL-02 → IL-03 (Abdulrahman, technical verification) closes the foundation; UI execution (IL-05…) starts with Azzam after IL-03.

## Not started

- Execution of IL-05…IL-50 (design system, features, backend) — planned in the catalog, ready to start now that the Foundation phase (IL-01…IL-04) is closed.

## Foundation Phase Closure (2026-12-21)

- **IL-02 & IL-03 (Technical Verification):** Completed and verified (`flutter analyze` clean, `flutter test` passing, app icon & 6s logo animation splash integrated).
- **D1 (PR #1):** Lead approved closing PR #1 (`develop → main`) without merging.
- **Status:** Foundation phase is **closed**. Ready for UI execution (`IL-05`…).

## Backup

Pre-change targeted backup for IL-01: `E:\FlutterProjects\.codex-prechange-backups\ironlife\20261212T230632Z-ironlife-il01-foundation-correction\manifest.json` (restore = copy its `files/` back over the listed paths on the IL-01 branch).
