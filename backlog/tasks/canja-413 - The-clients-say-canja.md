---
id: CANJA-413
title: The clients say canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:40Z'
labels:
  - canja-api
dependencies:
  - CANJA-412
type: chore
ordinal: 334000
workflow_history:
  - at: '2026-12-26T18:52:40Z'
    status: To Do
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
