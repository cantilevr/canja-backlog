---
id: CANJA-423
title: canja calls api.canja.pt
status: In Review
assignee: []
created_date: '2026-12-26T18:52:43Z'
updated_date: '2026-12-28T13:36:48Z'
field_updated_at:
  status: '2026-12-28T13:36:48.084Z'
  content: '2026-12-28T13:36:48.084Z'
labels:
  - canja-cli
dependencies:
  - CANJA-416
  - CANJA-422
type: chore
ordinal: 344000
workflow_history:
  - at: '2026-12-26T18:52:43Z'
    status: To Do
  - at: '2026-12-28T13:34:28Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T13:36:48Z'
    from: In Progress
    status: In Review
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The command's default address, used when `CANJA_API_URL` isn't set.

Starts once chore/canja-code has landed.

Integration branch: chore/canja-domain

Docs to update: canja-cli's README; doc-10.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 With no address set, canja calls https://api.canja.pt
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Change the built-in production address in `src/api/config.ts` to `https://api.canja.pt`; `CANJA_API_URL` stays the override.
- Update the tests that name the address, and have the test that runs without `CANJA_API_URL` check which address is used.
- Update `docs/patterns/configuration.md`, which names it. The README doesn't.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- `api.canja.pt` doesn't resolve yet: it goes live when canja-infra's `chore/canja-domain` (CANJA-420) lands. Merging this publishes a version whose default address fails until then; `CANJA_API_URL=https://api.lumeserve.com` reaches production meanwhile.
- That landing also stops serving `lumeserve.com`, so versions of the tool installed before this one need upgrading then.
<!-- SECTION:NOTES:END -->
