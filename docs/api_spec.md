# ShiftOps API Baseline

Base URL: `https://api.home2brantford.app/v1`, or Supabase REST plus Edge Functions for complex workflows.

## Authentication

| Method | Path | Purpose |
|---|---|---|
| POST | `/auth/login` | Login with email/password and return JWT, refresh token, and role claims. |
| POST | `/auth/refresh` | Refresh access token. |
| POST | `/auth/logout` | End session. |
| POST | `/auth/forgot-password` | Send password reset email. |

## Shifts

| Method | Path | Purpose |
|---|---|---|
| GET | `/shifts/current` | Load current shift, checklist status, and open note count. |
| POST | `/shifts/start` | Create or resume a shift for AM, PM, or NA. |
| POST | `/shifts/:id/acknowledge-pass-on` | Timestamp incoming pass-on acknowledgement. |
| PATCH | `/shifts/:id/stats` | Save NA stats header values. |
| POST | `/shifts/:id/submit-pass-on` | Submit final outgoing pass-on and optionally generate PDF. |

## Pass-on notes

| Method | Path | Purpose |
|---|---|---|
| GET | `/notes` | Search/filter notes by shift, section, status, priority, room, guest, and date range. |
| POST | `/notes` | Create a pass-on note. |
| PATCH | `/notes/:id` | Edit note status, text, or resolution details. |
| DELETE | `/notes/:id` | Manager-only soft deletion/redaction. |
| POST | `/notes/:id/escalate` | Create escalation record. |
| POST | `/notes/:id/replies` | Add threaded reply. |
| POST | `/notes/:id/read` | Record read receipt. |

## Checklists

| Method | Path | Purpose |
|---|---|---|
| GET | `/checklists/today` | Load active shift checklist and completion state. |
| PATCH | `/checklist-items/:id` | Update completion state, notes, photos, or skip reason. |
| POST | `/checklist-items/:id/request-approval` | Request manager approval for restricted completion/skip. |

## Trackers

- `/trackers/cooktop`
- `/trackers/extended-stay`
- `/trackers/ooo`
- `/trackers/late-checkout/:date`

## Reporting

Manager endpoints include `/reports/shift-completion`, `/reports/open-items`, `/reports/escalations`, `/reports/incidents`, and `/reports/export`.
