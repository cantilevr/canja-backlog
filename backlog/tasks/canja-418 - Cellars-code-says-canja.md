---
id: CANJA-418
title: Cellar's code says canja
status: In Progress
assignee: []
created_date: '2026-12-26T18:52:41Z'
updated_date: '2026-12-27T23:24:16Z'
field_updated_at:
  content: '2026-12-27T23:24:16.867Z'
  status: '2026-12-27T23:24:16.867Z'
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
  - at: '2026-12-27T23:24:16Z'
    from: To Do
    status: In Progress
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

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Rename the cookies (`canja_cart`, `canja_lang`), the proxy's headers (`x-canja-address`, `x-canja-language`, `x-canja-url`), the settings (`CANJA_API_URL`, `CANJA_TEST_FAILURES`), the catalogue's `sessionStorage` key (`canja.catalogue:…`), the lint rule (`canja/no-alias-within-folder`) and the package. Nothing reads the old names.
- Take `canja-api-client` with CANJA-413's names, and `canja-cli` with CANJA-416's `canja` command once it is published, which the end-to-end tests invite their seller with.
- Give the end-to-end tests' API its `CANJA_*` settings and read its `canja_session` cookie. The tests' database keeps its name and roles (CANJA-442).
- Keep what people read ("lume") and the addresses on `lumeserve.com`.
- Update this repo's docs that name any of these.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- Waits for CANJA-416: `canja-cli` 0.0.1 still has the `lume` command and sends the old admin header, which the API's current image doesn't take. Until its next number is taken, `e2e` fails.
<!-- SECTION:NOTES:END -->
