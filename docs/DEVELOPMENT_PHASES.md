# Development Phases & Milestones

Catalog method (TARAWAH-style): GitHub hosts Milestones, Issues (IL-01…IL-50), Labels, dependencies, acceptance criteria and progress. Development itself is local; every Issue has its own `feature/IL-XX-<slug>` branch and a PR into `main`. No dates are set on Milestones until a realistic schedule exists (D7). GitHub usernames are unverified, so Assignees stay empty and real names/roles are written in each Issue body.

Team coverage in every Milestone (once joined): **عزام أحمد** will be present as Primary Owner (UI milestones) or named **Backup Execution Owner** (all other Issues) per `TEAM_PERFORMANCE_AND_BACKUP_POLICY.md`; **خالد مقبل** will be the fitness-domain owner/reviewer for nutrition, progress, training-content and content-acceptance work. Neither has joined yet — عبدالرحمن الزبيدي is currently the sole active member preparing the technical foundations, with no UI execution assigned to absent members. Evaluation is 100 points per completed Issue for the actual executor (quality 35, acceptance 25, timing after takeover 15, tests/docs 15, collaboration/handover 10).

## Releases

| Release | Name | Milestones | Goal |
|---|---|---|---|
| V0.1 | Prototype | MS-01…MS-04 | Corrected foundation, Design System, shared components, clickable prototype screens with mock data |
| V0.5 | Private Alpha | MS-05, MS-06 | Backend decision implemented; real accounts, sport profile, core training/nutrition/progress loop for a small closed group |
| V0.9 | Closed Beta | MS-07 | Feature-complete V1.0 scope in beta: food search, privacy/account deletion, basic content management, QA incl. iOS verification on macOS |
| V1.0 | Public Release | MS-08 | Store/compliance/release readiness for the defined core scope |
| V1.1–V1.5 | Enhancements | MS-09 | Water tracking (D6), advanced analytics, meal plans, program templates, export/share, full Admin Web, performance/sync improvements |
| V2.0 | AI & Ecosystem | MS-10 | AI Coach, Community, Trainers, Subscriptions — each separately scoped/decided |
| V3.0 | Expansion | MS-11 | Clubs/gyms, devices/wearables, health integrations (HealthKit/Health Connect), new locales/markets |

## Milestone Map (11 Milestones, 50 detailed Issues)

| Milestone | Issues | Owner mix | Exit criteria |
|---|---|---|---|
| MS-01 Foundation Correction (V0.1) | IL-01…IL-04 | عبدالرحمن (عزام backup/reviewer) | Docs/workflow corrected to TARAWAH + `main`; no GitHub Actions; GitHub catalog created (both after review gates) |
| MS-02 Design System & Visual Identity (V0.1) | IL-05…IL-10 | عزام | Tokens + UI Guide approved |
| MS-03 Shared UI Components (V0.1) | IL-11…IL-16 | عزام | Component set with RTL/LTR + responsive rules |
| MS-04 Prototype Screens (V0.1) | IL-17…IL-22 | عزام | Clickable core-loop prototype, mock data only |
| MS-05 Backend & Data Gate (V0.5) | IL-23…IL-26 | عبدالرحمن + خالد (content/domain foundation IL-26) + عزام backup | **Backend decision ADR approved before any real data integration** (Supabase = first candidate to evaluate on cost/security/scale/access, not a preconcluded choice — D4); local-storage/sync strategy; content catalog foundation with domain review standards |
| MS-06 Private Alpha Core (V0.5) | IL-27…IL-38 | عبدالرحمن (integration) + عزام (nutrition/progress/profile/settings UIs + backup) + خالد (domain acceptance: BMR/TDEE, foods, measurements, training content) | Core loop functional for closed alpha testers |
| MS-07 Closed Beta Completeness (V0.9) | IL-39…IL-46 | عزام (privacy/content UIs, localization & visual QA + backup) + عبدالرحمن (technical, iOS verification) + خالد (content/functional acceptance) | V1.0 scope complete in beta; privacy/deletion proven; iOS verified on a real Mac/Xcode (D8) |
| MS-08 Public Release (V1.0) | IL-47…IL-50 | عبدالرحمن + عزام (store assets) | Signed/store-ready release with rollback notes |
| MS-09 Post-launch Enhancements (V1.1–V1.5) | To be broken down when activated | Mixed (عزام backup + خالد domain when broken down) | Scoped per minor release |
| MS-10 AI & Ecosystem (V2.0) | To be broken down when activated | Mixed (عزام backup when broken down) | Separate decisions (AI safety/cost, payments, moderation) |
| MS-11 Clubs, Devices, Health & Expansion (V3.0) | To be broken down when activated | Mixed (عزام backup + خالد domain when broken down) | Partner/device integration requirements |

## V1.0 Scope Boundary

Included: accounts & athletic (sport) profile, exercise library, workout programs & sessions, exercise logging & basic progress history, calories & macros, food search & logging, weight & body measurements, basic content management (structured data files + controlled import/publish — not a full Admin Web, D5), privacy & account deletion (JSON export initially, D9).

Excluded from V1.0: AI Coach, Community, Trainers, Subscriptions (V2.0); clubs, devices, health integrations (V3.0); water tracking (V1.1, D6).

## Execution Order

MS-01 → MS-02 → MS-03 → MS-04 (V0.1) → MS-05 gate → MS-06 (V0.5) → MS-07 (V0.9) → MS-08 (V1.0). Within a milestone, Issues with no mutual dependency may run on parallel branches; dependent Issues start only after their predecessors merge into `main`. Full Issue detail (owners, dependencies, branches, acceptance criteria) lives in the GitHub catalog created under IL-04.
