---
id: CANJA-386
title: 'canja-cellar: take the 0.0.x packages'
status: In Progress
assignee: []
created_date: '2026-12-26T14:56:31Z'
updated_date: '2026-12-27T17:01:21Z'
field_updated_at:
  content: '2026-12-27T17:01:21.504Z'
  status: '2026-12-27T17:01:21.504Z'
labels:
  - canja-cellar
dependencies:
  - CANJA-380
  - CANJA-381
  - CANJA-384
type: chore
ordinal: 307000
workflow_history:
  - at: '2026-12-26T14:56:32Z'
    status: To Do
  - at: '2026-12-27T17:01:21Z'
    from: To Do
    status: In Progress
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
New: canja-api-client, canja-tokens and canja-cli at 0.0.x, in place of lume-api-client 5.0.0, lume-tokens 0.5.0 and lume-cli 2.0.2, with what the client's changes since 5.0.0 ask for.
Goes away: the lume-* packages.

Integration branch: chore/commit-hash-versions

Docs to update: none.
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Every @cantilevr package it installs is a canja-* one, at 0.0.x
- [ ] #2 The catalogue and a wine's page look and work as before
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `@cantilevr/canja-api-client`, `canja-tokens` and `canja-cli`, each 0.0.1, take the place of `lume-api-client` 5.0.0, `lume-tokens` 0.5.0 and `lume-cli` 2.0.2, in `package.json`, every import, the lint rules that name the client, and the docs.
- The client's changes since 5.0.0 are read against what canja-cellar calls, and followed where they ask for something.
- The built app is compared before and after.
<!-- SECTION:PLAN:END -->
