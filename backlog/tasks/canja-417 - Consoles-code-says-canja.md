---
id: CANJA-417
title: Console's code says canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:41Z'
updated_date: '2026-12-26T20:20:11Z'
field_updated_at:
  content: '2026-12-26T20:20:11.333Z'
labels:
  - canja-console
dependencies:
  - CANJA-413
  - CANJA-416
type: chore
ordinal: 338000
workflow_history:
  - at: '2026-12-26T18:52:41Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
`LumeForm`, `useLumeForm`, `lume.lastAccount`, `lume.language`, the lint rules and the end-to-end tests' names change, with the client of CANJA-413 and the command of CANJA-416, which the tests use to invite their owner. What the browser stored under the old names is simply forgotten. What people read stays "lume", and addresses stay on `lumeserve.com`, until chore/canja-domain.

Integration branch: chore/canja-code

Docs to update: canja-console's docs that name them.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No code or browser storage name says lume, apart from the tests' database
- [ ] #2 The session, the language choice and the last account work
- [ ] #3 All tests pass, end-to-end ones included
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
