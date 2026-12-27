---
id: CANJA-388
title: 'canja-console: take the 0.0.x packages'
status: To Do
assignee: []
created_date: '2026-12-26T14:56:32Z'
updated_date: '2026-12-26T18:53:08Z'
field_updated_at:
  content: '2026-12-26T18:53:08.119Z'
labels:
  - canja-console
dependencies:
  - CANJA-380
  - CANJA-381
  - CANJA-384
type: chore
ordinal: 309000
workflow_history:
  - at: '2026-12-26T14:56:32Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
New: canja-api-client, canja-tokens and canja-cli at 0.0.x, in place of lume-api-client 5.0.0, lume-tokens 0.5.0 and lume-cli 0.4.4. Since 5.0.0 the authorization and connection ids are UUIDs in the spec. `e2e/support/seed.ts` runs `lume invite`.
Goes away: the lume-* packages.

Integration branch: chore/commit-hash-versions

Docs to update: none.
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Every @cantilevr package it installs is a canja-* one, at 0.0.x
- [ ] #2 Connecting an agent and disconnecting it work as before
- [ ] #3 The e2e tests invite their owner through the new canja-cli
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
