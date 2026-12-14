# Team Responsibilities

IRONLIFE is currently built locally by عبدالرحمن الزبيدي alone (foundation and technical supervision). عزام أحمد and خالد مقبل are approved future members who have **not joined yet**; their roles below are approved and take effect upon joining, and the project is being prepared to receive their contributions. GitHub is the shared catalog/remote only (Milestones/Issues/Labels live there; local development only — see `GIT_WORKFLOW.md`).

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

Upon joining, Azzam works locally and submits through independent task branches/PRs to `main`. He does **not** own core technical infrastructure (routing wiring, providers/data layer, backend, GitHub administration).

### Backup Execution Member (all milestones)

Upon joining, Azzam is also the team's **backup execution member in every Milestone**: whenever he is not the Primary Owner of an Issue, he is named its Backup Owner and may execute it if the lead activates the backup under the documented triggers (unavailability, missed agreed date without progress, blocker, unresponsiveness, or Milestone risk) — never by silent takeover, and never as reviewer of his own rescue work (review moves to the lead/third member). Completed rescue work earns him the full recorded evaluation (100-point rubric, actual-executor rule) and the `contribution:rescue` label. When Azzam is Primary Owner, another member is his reviewer/support instead of a double backup assignment. Full policy: `TEAM_PERFORMANCE_AND_BACKUP_POLICY.md`.

## خالد مقبل — Fitness Domain Specialist / Nutrition & Progress

Approved future domain member (not yet joined; role effective upon joining — not a backend/Flutter builder by virtue of nutrition duties). Owns deliverable domain work and functional acceptance in his scope once joined:

- Nutrition requirements: calories/macros, food logging/search requirements, and review of BMR/TDEE formulas and assumptions before they are implemented/accepted
- Food content organization: sources, units/portions, local foods, and review of nutrition data before publishing
- Progress indicators and body measurements: what to track and how it should be interpreted for a trainee
- Exercise-library and workout-program requirements; review of training-content correctness and workout plans
- Realistic functional test cases for nutrition/progress/training flows, and functional acceptance feedback on related features
- Content review gate: training/nutrition content is not published/accepted without his domain review

His deliverables are requirement/review documents, content specifications, checklists and acceptance sign-offs recorded on the relevant Issues/PRs — implementation remains Azzam's (UI) and Abdulrahman's (technical/integration).

## File Ownership (conflict prevention)

| Area | Owner |
|---|---|
| `lib/main.dart`, `lib/app/app.dart`, `lib/app/routes/**`, `lib/core/**`, `lib/app/localization/locale_provider.dart`, `l10n.yaml`, `pubspec.yaml/lock`, `analysis_options.yaml`, `android/**`, `ios/**` configuration, `.github/**`, `supabase/**`, technical docs, technical tests | عبدالرحمن |
| Theme values (`app_colors.dart`, `app_typography.dart`), `lib/features/*/presentation/**`, `lib/features/shared/presentation/**`, `assets/{images,icons,animations,fonts}/**`, UI strings in `arb/app_*.arb`, `docs/UI_DEVELOPMENT_GUIDE.md`, visual tests/evidence | عزام |
| Domain requirement/review documents and content specifications under `docs/` (nutrition/progress/training content, test-case checklists), acceptance comments on Issues/PRs | خالد |
| `app_theme.dart` composition, production settings screen, generated files `lib/app/localization/l10n/**`, registering assets/fonts in `pubspec.yaml` | Coordinated, sequential: one owner per PR, never edited in parallel branches; generated localization files are regenerated (`flutter gen-l10n`), never hand-edited |

Rules:

- One Issue = one independent branch from latest `main` = one PR into `main`.
- The `app_router.dart` file is Abdulrahman's: Azzam delivers screens; routes are registered in the integration task.
- ARB source strings are Azzam's (UI copy); the locale/provider wiring is Abdulrahman's.
- Every PR lists touched files and local check evidence; عبدالرحمن reviews all PRs, عزام visually reviews integration PRs that change screens, and خالد gives functional/domain acceptance on nutrition, progress, training-content and content-management PRs.
- Backup activation and evaluation follow `TEAM_PERFORMANCE_AND_BACKUP_POLICY.md` (documented trigger → lead decision → execution on the same Issue branch → 100-point record naming the actual executor).
- Foundation placeholder screens (splash/home/settings) are temporary scaffolding, replaced by Azzam's production UI under their feature tasks.
