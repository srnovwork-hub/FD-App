# Offline Sync Design

ShiftOps is local-first. User actions write to Drift/SQLite before syncing to Supabase.

## Mutation flow

1. Write the changed record locally.
2. Add a pending operation to `pending_sync_operations`.
3. Show the user that the action is saved locally.
4. When connectivity returns, replay queued operations in order.
5. Mark each operation synced after server confirmation.
6. Pull server-side changes into the local mirror.

## Conflict handling

| Scenario | Resolution |
|---|---|
| Two agents edit the same note offline | Server timestamp wins, both versions retained in audit history. |
| Note is resolved offline and updated remotely | Resolution takes precedence and update is retained as thread/audit history. |
| Checklist template changes while a shift is offline | Existing completions are preserved and newly added template items are appended. |

## Sync indicators

- Green: fully synced.
- Orange: queued operations pending.
- Red: sync error with retry action.
- Timestamp: last successful sync time.
