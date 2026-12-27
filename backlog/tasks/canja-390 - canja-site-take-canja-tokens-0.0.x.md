---
id: CANJA-390
title: 'canja-site: take canja-tokens 0.0.x'
status: Done
assignee: []
created_date: '2026-12-26T14:56:32Z'
updated_date: '2026-12-27T21:43:28Z'
field_updated_at:
  status: '2026-12-27T21:43:28.182Z'
  content: '2026-12-27T21:43:28.182Z'
labels:
  - canja-site
dependencies:
  - CANJA-380
type: chore
ordinal: 311000
workflow_history:
  - at: '2026-12-26T14:56:33Z'
    status: To Do
  - at: '2026-12-27T21:35:55Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T21:43:03Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T21:43:28Z'
    from: In Review
    status: Done
    checked: {ac: [1], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
New: canja-tokens 0.0.x, from lume-tokens 0.3.0. Its sizes went from px to rem on the way.
Goes away: lume-tokens 0.3.0.

Integration branch: chore/commit-hash-versions

Docs to update: none.
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 At a 16px root the site looks as before, in both languages, on a phone and on a desktop
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `@cantilevr/canja-tokens` 0.0.1 takes the place of `lume-tokens` 0.3.0, in `package.json`, the style import, the PostCSS, Stylelint and ESLint settings, and the docs.
- Its sizes are in rem where they were in px. Every page is compared before and after at a 16px root, in both languages, on a phone and on a desktop, in Chromium and WebKit.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- Between lume-tokens 0.3.0 and canja-tokens 0.0.1, the values the site uses are the same at a 16px root, written in rem. The new `--breakpoint-sm` and the control height for touch screens aren't used here.
- Text, spacing and the breakpoint now follow the text size set in the browser, where most stayed fixed before. At double the default size on a 390px phone, 8 of the 11 pages scroll sideways: by 30 to 51px before this change, 46 to 67px after. On a 320px one, by up to 121px before and 137px after, and two pages that didn't now do, by 26px. The provider's email address, which doesn't wrap, is a cause. Left as it is.
- The docs give the breakpoint and the column in rem, and say the tokens have more than one breakpoint: lint now accepts `--breakpoint-sm` too.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-site/pull/25
<!-- SECTION:FINAL_SUMMARY:END -->
