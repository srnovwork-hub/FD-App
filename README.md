# ShiftOps — Home2 Suites Brantford

ShiftOps is an offline-first Flutter Android application scaffold for Home2 Suites by Hilton Brantford at 27 Sinclair Blvd., Building 2, Brantford, Ontario.

The app is designed to replace email-based shift pass-ons and informal checklist processes with a structured, timestamped operations platform for AM, PM, and Night Audit shifts.

## MVP scope

- Secure role-based login and protected navigation.
- Shift dashboard with checklist progress, open pass-on items, and urgent alerts.
- Incoming pass-on acknowledgement workflow before checklist work begins.
- AM/PM/NA checklist completion with notes, photos, skip reasons, and manager override hooks.
- Pass-on note feed with sections, priority, status, follow-up targets, carry-forward items, and escalation hooks.
- Night Audit stats header fields, including separate Pending Departures and Departed values.
- Operational trackers for cooktops, extended stays, out-of-order rooms, late checkout slots, and DNR lookup.
- Offline-first local persistence and sync queue architecture.

## Architecture

The repository follows the clean architecture structure described in the product specification:

```text
lib/
├── app/                 # App shell, routing, theme
├── core/                # Constants, shared utilities, infrastructure hooks
├── data/                # DTOs, data sources, repository implementations
├── domain/              # Pure Dart entities, repository contracts, use cases
└── presentation/        # Screens, widgets, Riverpod providers
```

## Technology choices

| Area | Choice |
|---|---|
| UI | Flutter / Dart |
| State management | Riverpod |
| Routing | Go Router |
| Local database | Drift / SQLite, to be added in implementation phase |
| Backend | Supabase PostgreSQL + Auth + Storage + Realtime |
| Push | Firebase Cloud Messaging |
| Exports | PDF generation |

## Current repository status

This commit establishes the initial app skeleton, domain models, route map, documentation, and SQL schema baseline. The repository intentionally avoids generated code until Flutter/Dart tooling is available in the build environment.

## Validation

The current execution environment does not include Flutter or Dart binaries, so static Flutter checks cannot be run here. Once tooling is available, run:

```bash
flutter pub get
flutter analyze
flutter test
```
