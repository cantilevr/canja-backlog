---
id: CANJA-386
title: 'canja-cellar: take the 0.0.x packages'
status: Done
assignee: []
created_date: '2026-12-26T14:56:31Z'
updated_date: '2026-12-27T17:05:50Z'
field_updated_at:
  status: '2026-12-27T17:05:50.828Z'
  content: '2026-12-27T17:05:50.828Z'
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
  - at: '2026-12-27T17:05:11Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T17:05:50Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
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
- [x] #1 Every @cantilevr package it installs is a canja-* one, at 0.0.x
- [x] #2 The catalogue and a wine's page look and work as before
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `@cantilevr/canja-api-client`, `canja-tokens` and `canja-cli`, each 0.0.1, take the place of `lume-api-client` 5.0.0, `lume-tokens` 0.5.0 and `lume-cli` 2.0.2, in `package.json`, every import, the lint rules that name the client, and the docs.
- The client's changes since 5.0.0 are read against what canja-cellar calls, and followed where they ask for something.
- The built app is compared before and after.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- canja-tokens 0.0.1 has the same values as lume-tokens 0.5.0.
- canja-api-client 0.0.1 has the same codes as lume-api-client 5.0.0. Its only changes are four ids that are now UUIDs, in the endpoints for connecting agents, which canja-cellar doesn't call. So nothing else in the code changes.
- canja-cli only creates the end-to-end tests' sellers. Its command is still `lume`. It brings its own admin client, which now waits 5 seconds for each attempt and 10 for a whole call, where it was 30 for each attempt.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-cellar/pull/54
<!-- SECTION:FINAL_SUMMARY:END -->
