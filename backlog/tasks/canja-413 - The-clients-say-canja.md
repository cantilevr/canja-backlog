---
id: CANJA-413
title: The clients say canja
status: Done
assignee: []
created_date: '2026-12-26T18:52:40Z'
updated_date: '2026-12-27T23:17:45Z'
field_updated_at:
  status: '2026-12-27T23:17:45.464Z'
  content: '2026-12-27T23:17:45.464Z'
labels:
  - canja-api
dependencies:
  - CANJA-412
type: chore
ordinal: 334000
workflow_history:
  - at: '2026-12-26T18:52:40Z'
    status: To Do
  - at: '2026-12-27T23:04:47Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T23:15:27Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T23:17:45Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The packages are already `canja-api-client` and `canja-api-admin-client` (CANJA-381). What they export follows: `LumeApiError`, `LumeRequestInit` and `lumeFetch` become `CanjaApiError`, `CanjaRequestInit` and `canjaFetch`, and they read and send the headers of CANJA-412.

Integration branch: chore/canja-code

Docs to update: canja-api `docs/modules/platform/web/openapi.md`.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Neither client exports a name with lume
- [x] #2 A refusal from the API is a CanjaApiError with its trace id
- [x] #3 Both clients are published at their next number
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Rename what the clients export: `LumeApiError`, `LumeRequestInit` and `lumeFetch` become `CanjaApiError`, `CanjaRequestInit` and `canjaFetch`, and the error's `name` follows.
- Read the trace id from `Canja-Trace-Id`, the header the API sends since CANJA-412. The admin key's header comes from whoever calls `configure`, so only the tests and docs name it.
- Rename the private workspace packages too: `canja-api-mutator` and `canja-api-clients`.
- Test that a refusal, a gateway failure and an unexpected answer each carry the trace id of that header.
- Update `docs/modules/platform/web/openapi.md`.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The only "lume" left in what is published is the spec's title, `lume API`, in the generated files' header comments; CANJA-422 changes it.
- The gateway failure and the unexpected answer take their trace id only from the header, and no test covered that, so one was added.
- This changes what the packages export with no alias, so an app changes its imports when it takes the new number: canja-cli in CANJA-416, Console in CANJA-417, Cellar in CANJA-418.
- CANJA-412's merge publishes both clients too, since their specs changed. This merge publishes the number after that one.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-api/pull/164
<!-- SECTION:FINAL_SUMMARY:END -->
