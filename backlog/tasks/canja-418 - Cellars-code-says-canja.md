---
id: CANJA-418
title: Cellar's code says canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:41Z'
updated_date: '2026-12-26T20:20:11Z'
field_updated_at:
  content: '2026-12-26T20:20:11.510Z'
labels:
  - canja-cellar
dependencies:
  - CANJA-413
  - CANJA-416
type: chore
ordinal: 339000
workflow_history:
  - at: '2026-12-26T18:52:42Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The cookies `lume_cart` and `lume_lang`, the `x-lume-*` headers, the setting `LUME_API_URL`, now `CANJA_API_URL` (CANJA-414 sets it in production), the storage names, the lint rules and the tests' names change, with the client of CANJA-413 and the command of CANJA-416. Carts and language choices kept under the old names are forgotten. What people read stays "lume", and addresses stay on `lumeserve.com`, until chore/canja-domain.

Integration branch: chore/canja-code

Docs to update: canja-cellar's docs that name them; doc-4.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No code, setting, cookie, header or browser storage name says lume, apart from the tests' database
- [ ] #2 A cart and a language choice are kept between visits
- [ ] #3 All tests pass, end-to-end ones included
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
