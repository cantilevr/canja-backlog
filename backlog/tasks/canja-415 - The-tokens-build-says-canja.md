---
id: CANJA-415
title: The tokens' build says canja
status: In Review
assignee: []
created_date: '2026-12-26T18:52:40Z'
updated_date: '2026-12-27T23:22:49Z'
field_updated_at:
  status: '2026-12-27T23:22:49.210Z'
  content: '2026-12-27T23:22:49.210Z'
labels:
  - canja-tokens
dependencies:
  - CANJA-393
type: chore
ordinal: 336000
workflow_history:
  - at: '2026-12-26T18:52:41Z'
    status: To Do
  - at: '2026-12-27T23:19:49Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T23:22:49Z'
    from: In Progress
    status: In Review
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Starts once chore/commit-hash-versions has landed. The build's own names (`lume/css`, `lume/tailwind`, `lume/js`, `lume/dts`) change. No token does.

Integration branch: chore/canja-code

Docs to update: canja-tokens `docs/README.md`, if it names them.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No lume is left in the repo's code
- [ ] #2 The package's contents are the same as before, apart from its version
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Rename the four Style Dictionary formats in `build.ts`, where they are defined and where they are used: `lume/css`, `lume/js`, `lume/dts` and `lume/tailwind` become `canja/css`, `canja/js`, `canja/dts` and `canja/tailwind`. They are the only `lume` left in the repo, and `docs/README.md` doesn't name them.

Pack the package before and after the change and compare the contents.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
`docs/README.md` doesn't name the formats, so no doc changes.
<!-- SECTION:NOTES:END -->
