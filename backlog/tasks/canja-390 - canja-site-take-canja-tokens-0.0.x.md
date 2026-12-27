---
id: CANJA-390
title: 'canja-site: take canja-tokens 0.0.x'
status: In Progress
assignee: []
created_date: '2026-12-26T14:56:32Z'
updated_date: '2026-12-27T21:35:55Z'
field_updated_at:
  content: '2026-12-27T21:35:55.058Z'
  status: '2026-12-27T21:35:55.058Z'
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
- [ ] #1 At a 16px root the site looks as before, in both languages, on a phone and on a desktop
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `@cantilevr/canja-tokens` 0.0.1 takes the place of `lume-tokens` 0.3.0, in `package.json`, the style import, the PostCSS, Stylelint and ESLint settings, and the docs.
- Its sizes are in rem where they were in px. Every page is compared before and after at a 16px root, in both languages, on a phone and on a desktop, in Chromium and WebKit.
<!-- SECTION:PLAN:END -->
