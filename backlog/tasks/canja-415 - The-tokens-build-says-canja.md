---
id: CANJA-415
title: The tokens' build says canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:40Z'
labels:
  - canja-tokens
dependencies:
  - CANJA-393
type: chore
ordinal: 336000
workflow_history:
  - at: '2026-12-26T18:52:41Z'
    status: To Do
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
