# UI Development Guide

Owner: **عزام أحمد** (UI/UX). This guide is the single reference for the visual presentation layer. Technical wiring (routing, providers, data) belongs to عبدالرحمن الزبيدي — see `TEAM_RESPONSIBILITIES.md`.

## Current State (foundation scaffold only)

- A central Material 3 theme exists (`lib/app/theme/`): `AppColors`, `AppTypography`, `AppTheme` (light/dark), plus `themeModeProvider` / `localeProvider` (in-memory for now).
- Foundation identity direction: black, metallic grey, silver — a strong, professional sport character. These values are **placeholders** until the Design System milestone (IL-05…) replaces them.
- Placeholder foundation screens exist (splash, home "under development", foundation settings). They are scaffolding, not final design, and are replaced by production screens feature by feature.
- No custom fonts or brand assets are bundled yet. When approved: Azzam adds files under `assets/fonts|icons|images`, and registration in `pubspec.yaml` is coordinated with the technical owner.

## Principles

1. **Design System first.** Colors, typography, spacing, radius, elevation and icons come from tokens (IL-05…IL-10), never ad-hoc per-screen values.
2. **Reusable components.** Buttons, inputs, cards, navigation and states are built once in `lib/features/shared/presentation/` and reused everywhere.
3. **Arabic RTL + English LTR.** Every screen is designed and visually tested in both directions; use Flutter localization (ARB sources in `lib/app/localization/arb/`) — no hard-coded UI strings. Generated files are never hand-edited.
4. **Responsive + Safe Areas.** Layouts must work on small phones and larger screens; use `SafeArea` and content constraints, avoid oversized elements and exaggerated spacing.
5. **States are designed, not improvised.** Loading, empty, and error presentations are part of every feature's UI delivery.
6. **Accessibility.** Contrast, touch targets, and text scaling are checked in the visual QA task (IL-44).

## Ownership Boundaries

- Azzam owns: theme token values, all `presentation/` layers, shared visual components, assets, UI strings, visual tests/evidence.
- Abdulrahman owns: `app_router.dart` registration, providers/domain/data wiring, `pubspec` asset/font registration, generated localization regeneration.
- Visual polish of a screen never includes business logic; integration tasks wire behavior behind the delivered UI. A finished UI alone does not mark a feature complete.
