---
id: CANJA-418
title: Cellar's code says canja
status: Done
assignee: []
created_date: '2026-12-26T18:52:41Z'
updated_date: '2026-12-27T23:31:54Z'
field_updated_at:
  status: '2026-12-27T23:31:54.681Z'
  content: '2026-12-27T23:31:54.681Z'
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
  - at: '2026-12-27T23:28:19Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T23:31:54Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The cookies `lume_cart` and `lume_lang`, the `x-lume-*` headers, the setting `LUME_API_URL`, now `CANJA_API_URL` (CANJA-414 sets it in production), the storage names, the lint rules and the tests' names change, with the client of CANJA-413 and the command of CANJA-416. Carts and language choices kept under the old names are forgotten. What people read stays "lume", and addresses stay on `lumeserve.com`, until chore/canja-domain.

Integration branch: chore/canja-code

Docs to update: canja-cellar's docs that name them; doc-4.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 No code, setting, cookie, header or browser storage name says lume, apart from the tests' database
- [x] #2 A cart and a language choice are kept between visits
- [x] #3 All tests pass, end-to-end ones included
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Rename the cookies (`canja_cart`, `canja_lang`), the proxy's headers (`x-canja-address`, `x-canja-language`, `x-canja-url`), the settings (`CANJA_API_URL`, `CANJA_TEST_FAILURES`), the catalogue's `sessionStorage` key (`canja.catalogue:…`), the lint rule (`canja/no-alias-within-folder`) and the package. Nothing reads the old names.
- Take `canja-api-client` 0.0.3, with CANJA-413's names, and `canja-cli` 0.0.2, with CANJA-416's `canja` command, which the end-to-end tests invite their seller with.
- Give the end-to-end tests' API its `CANJA_*` settings and read its `canja_session` cookie. The tests' database keeps its name and roles (CANJA-442).
- Keep what people read ("lume") and the addresses on `lumeserve.com`.
- Update this repo's docs that name any of these.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- Production needs `CANJA_API_URL` in canja-infra (CANJA-414) before it runs this image: without it the app has no API address. The two land together.
- The tests' admin key was renamed too, so `e2e/compose.yaml` holds the new key's hash.
- `docs/conventions.md` still says `charts/lume-cellar`: that is the chart's folder in canja-infra today.
- The site's privacy policy lists `lume_cart` and `lume_lang` until CANJA-427 changes it.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-cellar/pull/55
<!-- SECTION:FINAL_SUMMARY:END -->
