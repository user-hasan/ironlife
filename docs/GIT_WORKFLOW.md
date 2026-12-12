# Git Workflow — Local-First Team Development

## Principle: Local-First

IRONLIFE is developed **locally on each developer's own computer**:

```text
Developer A local copy → GitHub (central remote) → Developer B local copy
```

- GitHub is **only** the central repository for version control, code sharing/synchronization, branch management, Pull Requests, and code reviews.
- Every developer clones the repo, installs Flutter locally, runs/tests on their own device or emulator, works on their own branch, then pushes.
- **Never** require a shared remote desktop, cloud IDE, shared working directory, or GitHub Codespaces as the development environment.
- Never commit generated build files, local IDE state (`.idea/`, `.vscode/`, `*.iml`), or personal environment files (`.env*`, `local.properties`, keystores). These are covered by `.gitignore`.
- Never overwrite another developer's work. Always pull the latest `develop` before starting new work.

## Branches

| Branch | Purpose |
|---|---|
| `main` | Stable, production-ready. Protected. No direct pushes. |
| `develop` | Team integration branch. All feature PRs target `develop`. |
| `feature/<short-name>` | New feature work, branched from `develop`. |
| `fix/<short-name>` | Bug fixes, branched from `develop`. |

## One-Time Setup (per developer)

```bash
# Install Git and Flutter locally first, then authenticate GitHub CLI safely:
gh auth login
gh auth status

# Clone YOUR local copy:
git clone https://github.com/<owner>/ironlife.git
cd ironlife

# Configure your local identity (once):
git config user.name "Your Name"
git config user.email "you@example.com"
```

> Never paste a password or Personal Access Token into chat, code, or committed files. Use `gh auth login` (browser/keyring flow).

## Daily Workflow — Exact Commands

### 1. Sync with the latest `develop` before starting work

```bash
git switch develop
git pull origin develop
```

### 2. Create your work branch

```bash
git switch -c feature/add-workout-history
# or for a fix:
git switch -c fix/navigation-back-stack
```

### 3. Work locally, run, and test

```bash
cd apps/mobile
flutter pub get
flutter run
dart format .
flutter analyze
flutter test
```

### 4. Commit (Conventional Commits)

```bash
git status
git add <changed-files>
git commit -m "feat: add workout history screen"
```

Formats: `feat:`, `fix:`, `docs:`, `chore:`, `test:`, `refactor:` — e.g. `feat: add application foundation`, `fix: resolve navigation issue`, `docs: update development guide`, `chore: configure project structure`, `test: add initial widget tests`.

### 5. Push your branch

```bash
git push -u origin feature/add-workout-history
```

### 6. Open a Pull Request into `develop`

```bash
gh pr create --base develop --head feature/add-workout-history \
  --title "feat: add workout history screen" \
  --body "Summary, screenshots/video for UI changes, and test evidence."
```

Or use the GitHub web UI: **Pull requests → New pull request → base: `develop` ← compare: your branch**.

### 7. Code review (reviewer)

- Review the diff on GitHub; check scope, tests, and CI status.
- Comment / request changes on the PR. **Never push directly to someone else's feature branch without agreeing.**
- Author addresses requested changes locally, commits, and pushes again:

```bash
git add <changed-files>
git commit -m "fix: address review feedback on history screen"
git push
```

### 8. Merge into `develop`

- Merge only after approval **and** green CI (`flutter_ci`).
- Use a merge commit (or squash, per team agreement at the time) from the GitHub PR UI.
- After merge, sync your local copy:

```bash
git switch develop
git pull origin develop
git branch -d feature/add-workout-history
```

## Releasing: `develop` → `main`

- `main` only receives tested, stable code from `develop` (release PRs).
- Promote `develop` to `main` by opening a **Pull Request `develop` → `main`**, with review and green CI, at release time.
- Tag releases on `main` (e.g. `git tag v1.0.0 && git push origin v1.0.0`).

## Pulling Teammates' Work

```bash
git switch develop
git pull origin develop
cd apps/mobile
flutter pub get
```

This is how Developer B receives Developer A's merged changes: **A pushes → GitHub → B pulls**.

## Conflict Safety Rules

- Pull `develop` at the start of every work session; push small, frequent commits.
- Resolve conflicts **locally on your own copy**, test, then push — never force-push shared branches.
- If unsure whose change you would overwrite, stop and ask in the PR/team channel first.

## Branch Protection for `main` (GitHub Settings)

Recommended rules (Settings → Branches → Add rule for `main`):

- Require a Pull Request before merging (no direct pushes).
- Require approvals from other team members.
- Require status checks (`flutter_ci`) to pass before merging.
- Block force pushes and branch deletion.
- Apply the same PR requirement to `develop` if the plan allows it.
