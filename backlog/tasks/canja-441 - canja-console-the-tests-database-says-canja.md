---
id: CANJA-441
title: 'canja-console: the tests'' database says canja'
status: Done
assignee: []
created_date: '2026-12-26T20:20:04Z'
updated_date: '2026-12-28T16:18:43Z'
field_updated_at:
  status: '2026-12-28T16:18:43.769Z'
  content: '2026-12-28T16:18:43.769Z'
labels:
  - canja-console
dependencies:
  - CANJA-429
type: chore
ordinal: 362000
workflow_history:
  - at: '2026-12-26T20:20:05Z'
    status: To Do
  - at: '2026-12-28T16:13:11Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T16:18:11Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T16:18:43Z'
    from: In Review
    status: Done
    checked: {ac: [1], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The end-to-end tests start the API's newest image on their own database, `lume`, with the roles `lume_app` and `lume_owner` (`e2e/postgres-init.sql`, `e2e/compose.yaml`). Once CANJA-429's image is out, the API takes the role from its settings, so they become `canja`, `canja_app` and `canja_owner`.

Integration branch: chore/canja-infrastructure

Docs to update: none.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 No lume is left in e2e/, and the end-to-end tests pass
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- In `e2e/postgres-init.sql` and `e2e/compose.yaml`, the database becomes `canja`, and its roles `canja_app` and `canja_owner`, passwords included. The API takes the role from `spring.datasource.username` since CANJA-429, whose image is out, so nothing else changes.
- `docs/patterns/testing.md` names the database and the roles, so it changes with them.
- Check: the end-to-end tests, on a fresh database, in CI.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The API's `latest` image is built from `18a771a0`, CANJA-429's commit.
- A local stack started before this change needs `pnpm e2e:down` once before `pnpm e2e:up`: Postgres runs `postgres-init.sql` only on an empty database.
- The end-to-end tests ran in CI only: another repo's stack was using their ports locally.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-console/pull/100
<!-- SECTION:FINAL_SUMMARY:END -->
