---
id: CANJA-413
title: The clients say canja
status: In Progress
assignee: []
created_date: '2026-12-26T18:52:40Z'
updated_date: '2026-12-27T23:04:47Z'
field_updated_at:
  status: '2026-12-27T23:04:47.293Z'
  content: '2026-12-27T23:04:47.293Z'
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
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The packages are already `canja-api-client` and `canja-api-admin-client` (CANJA-381). What they export follows: `LumeApiError`, `LumeRequestInit` and `lumeFetch` become `CanjaApiError`, `CanjaRequestInit` and `canjaFetch`, and they read and send the headers of CANJA-412.

Integration branch: chore/canja-code

Docs to update: canja-api `docs/modules/platform/web/openapi.md`.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Neither client exports a name with lume
- [ ] #2 A refusal from the API is a CanjaApiError with its trace id
- [ ] #3 Both clients are published at their next number
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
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
In progress.
<!-- SECTION:NOTES:END -->
