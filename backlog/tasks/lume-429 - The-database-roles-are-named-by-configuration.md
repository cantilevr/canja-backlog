---
id: LUME-429
title: The database roles are named by configuration
status: To Do
assignee: []
created_date: '2026-12-26T18:52:45Z'
labels:
  - lume-api
dependencies:
  - LUME-420
type: chore
ordinal: 350000
workflow_history:
  - at: '2026-12-26T18:52:45Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The API's database roles are `lume_app` and `lume_owner`, and the first is written into `V4`, `V6` and `afterMigrate.sql`. The one in `V6` is dangerous: `platform.record_change()` records nothing unless `session_user` is `lume_app`, so with a renamed role the change history stops without an error.

The role's name comes from configuration (a Flyway placeholder), in the callback and in a new migration that replaces the function. `V4` and `V6` stay as they are, since Flyway refuses an applied migration that changed. Tests and local databases use `canja_app` and `canja_owner`; production keeps today's names until LUME-432 moves it.

Integration branch: chore/canja-infrastructure

Docs to update: canja-api's docs on persistence and tenancy.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 With roles of either name, the API starts, and a command writes its change history
- [ ] #2 On a new database, and on a copy of production's, every migration runs and none applied before is changed
- [ ] #3 Each account still sees only its own rows
- [ ] #4 Tests and local databases use canja_app and canja_owner
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
