# Git Workflow — Local-First (TARAWAH-style)

## Principle: All Development Is Local

IRONLIFE is developed entirely on each developer's own computer:

```text
Developer local copy → GitHub (central catalog/remote) → Teammate local copy
```

- Every developer clones the repo once, installs Flutter locally, and runs/tests/builds locally (emulator/device).
- GitHub is **only** the central project catalog and version-control remote: hosting, Milestones, Issues, Labels, assignments, branches, Pull Requests, reviews, and synchronized committed source code.
- **Never** develop through GitHub's web editor, GitHub Codespaces, a shared cloud IDE, or a remote server. No GitHub Actions is used in the current stage; all checks run locally.
- Never commit generated build files, local IDE state (`.idea/`, `.vscode/`, `*.iml`), or personal files (`.env*`, `local.properties`, keystores) — covered by `.gitignore`.
- Never overwrite a teammate's work. Pull the latest `main` before starting any task.

## Branches

| Branch | Purpose |
|---|---|
| `main` | The stable shared branch and only integration target. Never commit directly to it. |
| `feature/IL-XX-<slug>` | One dedicated branch per Issue (e.g. `feature/IL-01-foundation-workflow-correction`), branched from the latest `main`. |
| `fix/IL-XX-<slug>` | Fixes for an Issue, same rule. |

`develop` exists from the earlier setup and is **preserved frozen**: it is not used, not merged, and not deleted. PR #1 (`develop → main`, opened under the old setup) stays open until IL-01 is merged into `main` and its useful content is verified to be superseded; it is then closed **without merging** (decision D1 — after IL-01 lands, as a separate reviewed step).

## One-Time Setup (per developer)

```bash
# Install Git + Flutter locally, then authenticate GitHub CLI safely:
gh auth login
gh auth status

# Clone YOUR local copy once:
git clone https://github.com/user-hasan/ironlife.git
cd ironlife
git config user.name "Your Name"
git config user.email "you@example.com"
```

> Never paste passwords or Personal Access Tokens into chat, code, or committed files. Use `gh auth login`.

## Daily Workflow — Exact Commands

### 1. Sync `main` and create the task branch

```bash
git status
git switch main
git pull origin main
git switch -c feature/IL-XX-short-task-name
```

Each member replaces `IL-XX` with their own task number (e.g. `feature/IL-07-typography-system` for IL-07) and `<short-task-name>` with a short English slug for that task.

### 2. Work and verify locally

```bash
cd apps/mobile
flutter pub get
flutter run
dart format .
flutter analyze
flutter test
cd ../..
```

### 3. Commit only task-relevant files (Conventional Commits)

```bash
git status
git add <specific-files>
git diff --cached
git commit -m "docs: correct foundation workflow documentation"
```

### 4. Push the branch and open a PR into `main`

```bash
git push -u origin feature/IL-XX-short-task-name
gh pr create --base main --head feature/IL-XX-short-task-name \
  --title "<type>: IL-XX <task title>" \
  --body "Summary, local check evidence, screenshots/video for UI work."
```

### 5. Review and merge

- The project lead (عبدالرحمن الزبيدي) reviews every PR; عزام أحمد reviews visual aspects of integration PRs. PRs merge only after review approval. There is no CI gate currently — the PR must include local check evidence instead.
- After merge, everyone syncs before the next task:

```bash
git switch main
git pull origin main
git branch -d feature/IL-XX-short-task-name
```

## Backup Execution & Evaluation (عزام الاحتياطي)

Every Issue names a Primary Owner and, when that is not عزام أحمد, names him Backup Owner. Backup execution is activated only by the project lead with a documented trigger on the Issue (unavailability, missed agreed date without progress, blocker, unresponsiveness, or Milestone risk) — never silently. The backup then continues on the **same Issue branch** after coordinating with the primary owner, and completed rescue work is recorded with the 100-point evaluation (actual executor credited) per `TEAM_PERFORMANCE_AND_BACKUP_POLICY.md`. The executor is never their own reviewer: if backup execution is activated, review moves to the lead/third member. Apply the `contribution:rescue` label only after a rescue is actually completed and reviewed.

## Safety Rules

- Never work directly on `main`.
- Never run destructive commands automatically (`git reset --hard`, `git clean`, force-push, branch deletion, unreviewed merges).
- Before any commit/push: inspect `git status` and `git diff`, stage only relevant files, and check for secrets/`.env` files.
- Preserve uncommitted local work; if a pull would overwrite it, stop and commit/stash deliberately first.
- Branch protection for `main` (no direct pushes, PR + review required, no force-push/deletion) is the target setting in GitHub Settings → Branches; enable it when the plan allows, otherwise enforce it by team discipline.
