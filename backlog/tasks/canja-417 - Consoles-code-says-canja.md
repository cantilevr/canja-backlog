---
id: CANJA-417
title: Console's code says canja
status: Done
assignee: []
created_date: '2026-12-26T18:52:41Z'
updated_date: '2026-12-27T23:32:15Z'
field_updated_at:
  status: '2026-12-27T23:32:15.450Z'
  content: '2026-12-27T23:32:15.450Z'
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
  - at: '2026-12-27T23:25:39Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T23:30:12Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T23:32:15Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
`LumeForm`, `useLumeForm`, `lume.lastAccount`, `lume.language`, the lint rules and the end-to-end tests' names change, with the client of CANJA-413 and the command of CANJA-416, which the tests use to invite their owner. What the browser stored under the old names is simply forgotten. What people read stays "lume", and addresses stay on `lumeserve.com`, until chore/canja-domain.

Integration branch: chore/canja-code

Docs to update: canja-console's docs that name them.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 No code or browser storage name says lume, apart from the tests' database
- [x] #2 The session, the language choice and the last account work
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
- Take the API client CANJA-413 publishes (0.0.3), with its `CanjaApiError` and the `Canja-Trace-Id` header.
- Rename the forms' names and files: `CanjaForm`, `useCanjaForm`, `CanjaFormState`, in `canja-form.tsx` and `use-canja-form.ts`.
- Keep the last account and the language under `canja.lastAccount` and `canja.language`. The old names aren't read or cleaned up: what they held is forgotten.
- Rename the lint plugin to `canja/`, the package to `canja-console`, the Vite plugin, and the translation keys that name lume (`goToCanja`, `canja`), whose text stays "lume".
- End-to-end tests: the API's `CANJA_` settings, the Compose project, bucket, keys and test domains say canja. The database and its roles stay (CANJA-441).
- Take the `canja` command, `CANJA_API_URL` and `CANJA_API_KEY` for inviting the tests' owner (canja-cli 0.0.2, from CANJA-416).
- Update `docs/` to match.
- Left alone: what people read, which stays "lume", and the addresses on `lumeserve.com`.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The translation keys `goToCanja` and `canja` are code names, so they change; their text stays "lume".
- The tests' email sender keeps the display name "lume", which people read, as production's does.
- The tests' admin key changed, so its hash in `e2e/compose.yaml` did too.
- Once this lands, a browser that used Console starts afresh, once: the language is the browser's until you sign in, and with several accounts `/` shows the list. You also sign in again, as CANJA-412 renamed the API's session cookie.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-console/pull/98
<!-- SECTION:FINAL_SUMMARY:END -->
