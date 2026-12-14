# Team Performance & Backup Policy (عزام الاحتياطي التنفيذي)

Applies to all members and scales to future members. Full role/file ownership: `TEAM_RESPONSIBILITIES.md`. Workflow commands: `GIT_WORKFLOW.md`.

Status note: عزام أحمد has not joined yet. This policy is approved and ready, but backup activation applies only after he joins; until then عبدالرحمن الزبيدي is the sole active executor preparing the technical foundations.

## Coverage Rule

Every Milestone must visibly include **عزام أحمد** as Backup Execution Member:

- Each Issue names one **Primary Owner** (accountable for delivery) and, when the primary is not Azzam, names Azzam as **Backup Owner** (`backup:azzam` label).
- When Azzam is the Primary Owner, he is not double-booked as his own backup: the other relevant member is named reviewer/support, and Azzam still counts as present in the Milestone.
- Labels `role:primary`/`role:backup` reflect this naming; `contribution:rescue` is applied **only after** a backup execution actually completes.

## When the Project Lead Activates Backup Execution

The lead (عبدالرحمن الزبيدي) may activate Azzam's backup execution only when at least one is documented on the Issue:

- Primary owner unavailable, or
- agreed date passed without clear progress, or
- a blocker prevents completion, or
- primary owner unresponsive after a status request, or
- the Milestone is at risk because of this Issue.

A minor delay or a solvable blocker is **not** enough: document the state first, give the owner a chance to resolve it, then decide reassignment. Work never gets silently taken away.

## How Handover Works

1. Lead records the activation reason as an Issue comment (see template below).
2. Azzam executes on the same Issue branch (`feature/IL-XX-<slug>`) after pulling the latest `main` and coordinating with the primary owner/lead; separate competing branches for the same Issue are not created.
3. The PR/evidence remains linked to the same Issue. Apply `contribution:rescue` only when the rescue work is complete and reviewed.
4. **The executor is never their own reviewer.** When backup execution is activated, review moves away from the executor (to the lead, plus خالد مقبل for domain acceptance where relevant) — including when the named reviewer in the Issue body was the backup owner. The lead's merge approval is separate from executor self-approval.

## Evaluation — 100 Points Per Completed Issue

| Criterion | Points |
|---|---:|
| Execution quality | 35 |
| Meeting acceptance criteria | 25 |
| On-time delivery **after actual takeover/start** | 15 |
| Tests & documentation | 15 |
| Collaboration, review & handover | 10 |
| **Total** | **100** |

- Points go to whoever **actually executed** the work, not to the originally named owner alone.
- If Azzam completes a backup rescue, the contribution and score are recorded on the Issue (and summarized in `PROGRESS_REPORT.md` at Milestone close).
- No automatic deduction from the primary owner for delays outside their control: the documented cause is considered and performance is judged fairly.

## Required Record (Issue closing comment template)

```text
Primary Owner:
Actual Executor:
Backup activated (Azzam)? Yes/No
Reason for reassignment (if any):
Actual start date:
Delivery date:
Reviewer (must differ from Actual Executor):
Review result:
Final score (of 100) + breakdown:
PR / evidence link:
```

This record is the scalable template for every member, not only Azzam.
