---
id: CANJA-388
title: 'canja-console: take the 0.0.x packages'
status: Done
assignee: []
created_date: '2026-12-26T14:56:32Z'
updated_date: '2026-12-27T17:36:10Z'
field_updated_at:
  status: '2026-12-27T17:36:10.696Z'
  content: '2026-12-27T17:36:10.696Z'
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
  - at: '2026-12-27T17:27:39Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T17:36:00Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T17:36:10Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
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
- [x] #1 Every @cantilevr package it installs is a canja-* one, at 0.0.x
- [x] #2 Connecting an agent and disconnecting it work as before
- [x] #3 The e2e tests invite their owner through the new canja-cli
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `@cantilevr/canja-api-client`, `canja-tokens` and `canja-cli`, each 0.0.1, take the place of `lume-api-client` 5.0.0, `lume-tokens` 0.5.0 and `lume-cli` 0.4.4, in `package.json`, every import, the lint and test settings that name them, and the docs.
- The client's authorization and connection ids are UUIDs now: what Console does with them is checked, and followed where needed.
- The built app is compared before and after.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- canja-tokens 0.0.1 has the same values as lume-tokens 0.5.0.
- canja-api-client 0.0.1 differs from lume-api-client 5.0.0 only in four ids, which are now UUIDs: Allow's `authorization`, the `id` of an authorization read or denied, and a disconnected agent's `connectionId`. Console sends them as before.
- `isAuthorizationId` now takes its rule from the client, `schemas.GetAuthorizationParams`, as `accountId` and `wineId` do, in place of Console's own `z.uuid()`; `docs/pages/connect.md` no longer says why it couldn't. This is what CANJA-370 agreed for when Console took this client.
- canja-cli only invites the end-to-end tests' owners, and `invite`'s flags are the same as 0.4.4's. Its command is still `lume`. Since 0.4.4 it checks its flags before calling the API, and waits 5 seconds for each attempt and 10 for a whole call, where it was 30 for each attempt.
- `vitest.config.ts` no longer lists `zod`: Console's own code loads it only through the client now.
- Most of the changed files change only an import. Some are laid out on more lines, since the new name is longer.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-console/pull/97
<!-- SECTION:FINAL_SUMMARY:END -->
