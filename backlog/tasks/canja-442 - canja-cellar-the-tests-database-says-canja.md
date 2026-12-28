---
id: CANJA-442
title: 'canja-cellar: the tests'' database says canja'
status: Done
assignee: []
created_date: '2026-12-26T20:20:05Z'
updated_date: '2026-12-28T16:18:02Z'
field_updated_at:
  status: '2026-12-28T16:18:02.919Z'
  content: '2026-12-28T16:18:02.919Z'
labels:
  - canja-cellar
dependencies:
  - CANJA-429
type: chore
ordinal: 363000
workflow_history:
  - at: '2026-12-26T20:20:05Z'
    status: To Do
  - at: '2026-12-28T16:13:17Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T16:16:19Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T16:18:02Z'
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
- `e2e/postgres-init.sql` creates the database `canja` and the roles `canja_owner` and `canja_app`, as canja-api's own tests do since CANJA-429.
- `e2e/compose.yaml` gives the API those names, and the health check waits for the database `canja`.
- Nothing else changes: canja-cellar's docs don't name the database or its roles.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- `canja-api:latest` is built from CANJA-429's commit, `18a771a0`, so the API takes the role's name from its settings.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-cellar/pull/57
<!-- SECTION:FINAL_SUMMARY:END -->
