# supabase (Placeholder)

Reserved for the future Supabase backend (PostgreSQL).

Planned structure:

```text
supabase/
├── migrations/   # SQL migrations (applied in order)
├── functions/    # Edge Functions
└── tests/        # database/function tests
```

**Status: not started.** No Supabase project or CLI schema exists yet, and the Flutter app does not depend on Supabase. Scaffold this folder only when the first backend feature is scheduled (see `docs/ARCHITECTURE.md` and `docs/ROADMAP.md`). Never commit real keys/tokens here — use `.env.example` patterns and git-ignored local files.
