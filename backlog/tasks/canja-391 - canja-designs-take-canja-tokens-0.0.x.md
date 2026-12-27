---
id: CANJA-391
title: 'canja-designs: take canja-tokens 0.0.x'
status: Done
assignee: []
created_date: '2026-12-26T14:56:33Z'
updated_date: '2026-12-27T21:54:24Z'
field_updated_at:
  status: '2026-12-27T21:54:24.176Z'
  content: '2026-12-27T21:54:24.176Z'
labels:
  - canja-designs
dependencies:
  - CANJA-380
type: chore
ordinal: 312000
workflow_history:
  - at: '2026-12-26T14:56:33Z'
    status: To Do
  - at: '2026-12-27T21:44:46Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T21:50:30Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T21:54:24Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
New: canja-tokens 0.0.x, from lume-tokens 0.1.0. Its sizes went from px to rem on the way. CI here checks only commit messages, so the pull request says the build was run.
Goes away: lume-tokens 0.1.0.

Integration branch: chore/commit-hash-versions

Docs to update: none.
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The designs install and build on canja-tokens 0.0.x
- [x] #2 At a 16px root every design looks as before
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `@cantilevr/canja-tokens` 0.0.1 takes the place of `lume-tokens` 0.1.0, in `package.json`, the style import and the README.
- The repo holds no design now, each milestone's being deleted once it lands. So the last designs, restored from git history in a scratch copy, are built with both packages and compared in every state, language and size.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- lume-tokens 0.1.0 had only the colours, the font, the radius and the control height. canja-tokens 0.0.1 has the same ones, the sizes in rem, and also defines Tailwind's own spacing and text sizes, with the values Tailwind gives them.
- canja-tokens also gives touch-sized controls to any page opened on a touch device. On an iPad, that drew the laptop and desktop designs, which are for a mouse, with 44px controls instead of 36px. `Viewer.tsx` now sets the control height of the frame shown, from the tokens' `size`, so a design looks the same wherever it's opened.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-designs/pull/18
<!-- SECTION:FINAL_SUMMARY:END -->
