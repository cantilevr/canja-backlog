---
id: CANJA-429
title: The database roles are named by configuration
status: In Progress
assignee: []
created_date: '2026-12-26T18:52:45Z'
updated_date: '2026-12-28T15:23:32Z'
field_updated_at:
  content: '2026-12-28T15:23:32.857Z'
  status: '2026-12-28T15:23:32.857Z'
labels:
  - canja-api
dependencies:
  - CANJA-420
type: chore
ordinal: 350000
workflow_history:
  - at: '2026-12-26T18:52:45Z'
    status: To Do
  - at: '2026-12-28T15:23:32Z'
    from: To Do
    status: In Progress
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The API's database roles are `lume_app` and `lume_owner`, and the first is written into `V4`, `V6` and `afterMigrate.sql`. The one in `V6` is dangerous: `platform.record_change()` records nothing unless `session_user` is `lume_app`, so with a renamed role the change history stops without an error.

The role is a Flyway placeholder whose value is `spring.datasource.username`, which every environment already sets, so there is no new setting. `afterMigrate.sql`, which runs at every start, uses it for its grants and also creates `platform.record_change()` again. A new migration wouldn't do: it runs once, so a database copied to one with other roles would keep the old name. `V4` and `V6` stay as they are, since Flyway refuses an applied migration that changed.

Tests and local databases use `canja_app` and `canja_owner`; production keeps today's names until CANJA-432.

Starts once chore/canja-domain has landed.

Integration branch: chore/canja-infrastructure

Docs to update: canja-api's docs on persistence and tenancy.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 With roles of either name, the API starts, and a command writes its change history
- [ ] #2 The same holds on a database copied from one whose roles had the other names
- [ ] #3 No migration applied before is changed or runs again
- [ ] #4 Each account still sees only its own rows
- [ ] #5 Tests and local databases use canja_app and canja_owner
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `Migrations` gives every Flyway run a placeholder, `appRole`, whose value is the username the app connects with (`spring.datasource.username`). No new setting.
- `afterMigrate.sql` grants to `${appRole}` and creates `platform.record_change()` again, with `${appRole}` in its `session_user` check, before it attaches the trigger. It runs at every start, after `V4` and `V6`, so its version always wins, on a copied database too. `V4` and `V6` aren't touched.
- The tests' roles, which `check-image.sh` shares, become `canja_app` and `canja_owner`.
- One new test starts the API on a copy of a database made under other role names, restored without owners or grants as CANJA-432 will do, and checks the history, the accounts' isolation, and that no migration ran again.
- Docs: `configuration.md`, `patterns/tenancy.md`, `patterns/commands.md`, `patterns/testing.md`, and `platform`'s persistence and testing files.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
In progress.
<!-- SECTION:NOTES:END -->
