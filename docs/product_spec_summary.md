# ShiftOps Product Specification Summary

## Property

Home2 Suites by Hilton Brantford, 27 Sinclair Blvd., Building 2, Brantford, Ontario.

## Business purpose

ShiftOps centralizes hotel shift operations by replacing email pass-ons and informal checklist processes with a mobile-first operational record. Each shift is required to acknowledge incoming pass-ons, complete its checklist, document incidents and follow-ups, and submit an outgoing pass-on.

## Users and roles

| Role | Key capabilities |
|---|---|
| Guest Service Agent | Complete shift checklists, create/read pass-ons, log incidents, use room/DNR/tracker tools. |
| Night Auditor | Agent permissions plus Night Audit workflow, stats header, room charge/no-show/roll/day-use notes. |
| Housekeeping Manager | HK-tagged notes, room statuses, housekeeping action acknowledgement. |
| Maintenance | Maintenance-tagged requests, status updates, completion notes/photos. |
| Director of Sales | Group/corporate pass-ons and group folio notes. |
| Guest Services Manager | Escalation approvals, reports, overrides, pass-on redaction with audit trail. |
| General Manager | Full visibility, DNR management, audit logs, user/role management. |
| Admin | System configuration, checklist templates, integrations, system logs. |

## Shift structure

| Shift | Time | Primary responsibilities |
|---|---|---|
| AM | 7:00 AM–3:00 PM | Acknowledge NA pass-on, departures, breakfast sold count, room assignment review, group/corporate arrivals, late checkout tracking. |
| PM | 3:00 PM–11:00 PM | Acknowledge AM pass-on, peak arrivals, VCC authorizations, incidentals, cooktops, guest requests, late arrivals handoff. |
| NA | 11:00 PM–7:00 AM | Acknowledge PM pass-on, late arrivals, Night Audit process, no-shows/rolls/day-use notes, stats header, AM handoff. |

## Pass-on principles

- Open, action-required, and awaiting-response notes carry forward automatically.
- Items carried forward through more than two shifts auto-escalate to management.
- Incoming shifts must acknowledge pass-on sections before beginning normal work.
- Notes retain full audit history for edits, redactions, resolutions, read receipts, and escalations.

## Priority MVP features

1. Authentication and role-gated navigation.
2. Shift start and incoming pass-on acknowledgement.
3. Pass-on note creation, feed, formatting, status, priority, and follow-up tagging.
4. Shift checklist completion from templates.
5. Night Audit stats header entry.
6. DNR lookup and room directory.
7. Offline-first writes and sync queue.
8. Push notifications for escalations and mentions.
9. PDF pass-on export.
