---
id: CANJA-383
title: 'canja-api: the emails take canja-tokens 0.0.x'
status: Done
assignee: []
created_date: '2026-12-26T14:56:30Z'
updated_date: '2026-12-27T16:24:17Z'
field_updated_at:
  status: '2026-12-27T16:24:17.457Z'
  content: '2026-12-27T16:24:17.457Z'
labels:
  - canja-api
dependencies:
  - CANJA-380
type: chore
ordinal: 304000
workflow_history:
  - at: '2026-12-26T14:56:30Z'
    status: To Do
  - at: '2026-12-27T16:15:00Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T16:23:52Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T16:24:17Z'
    from: In Review
    status: Done
    checked: {ac: [1], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
`emails/` is on lume-tokens 0.1.0, whose sizes are px. They are rem now, which not every email client reads.

New: canja-tokens 0.0.x; `minimumReleaseAgeExclude: ["@cantilevr/*"]` in `emails/pnpm-workspace.yaml`, as the other repos have, so a fresh version installs at once; the sizes `Layout.tsx` uses (`radius.base`, `size.controlTouch`) converted to px at 16px to the rem.
Goes away: lume-tokens 0.1.0.

Integration branch: chore/commit-hash-versions

Docs to update: canja-api `docs/modules/notification/emails.md`, where px comes from.
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The built emails' HTML is the same as before the upgrade, with no rem
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `emails/` takes `@cantilevr/canja-tokens` 0.0.1 in place of `@cantilevr/lume-tokens` 0.1.0, and `emails/pnpm-workspace.yaml` leaves `@cantilevr/*` out of the minimum release age, as the other repos do.
- `Layout.tsx` converts the two sizes it uses, `radius.base` and `size.controlTouch`, from rem to px at 16px to the rem.
- The test that renders every email also checks that no size is in rem.
- `docs/modules/notification/emails.md` says where px comes from; the README and the emails action name the new package.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- 0.0.1's colours and font are the ones 0.1.0 had; only the sizes changed, from px to rem.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-api/pull/161
<!-- SECTION:FINAL_SUMMARY:END -->
