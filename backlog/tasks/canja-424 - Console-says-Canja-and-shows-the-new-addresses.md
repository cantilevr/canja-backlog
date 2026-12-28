---
id: CANJA-424
title: Console says Canja and shows the new addresses
status: Done
assignee: []
created_date: '2026-12-26T18:52:43Z'
updated_date: '2026-12-28T13:30:01Z'
field_updated_at:
  status: '2026-12-28T13:30:01.949Z'
  content: '2026-12-28T13:30:01.949Z'
labels:
  - canja-console
dependencies:
  - CANJA-417
type: chore
ordinal: 345000
workflow_history:
  - at: '2026-12-26T18:52:43Z'
    status: To Do
  - at: '2026-12-28T12:51:20Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T12:56:14Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T13:30:01Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The name in page titles, the bar, texts and messages in both languages; the start of a shared link's address, now `garrafeira.canja.pt/`; and the links to the legal texts, now on `canja.pt`. No design: the look, the colours and the Portuguese form of address stay as they are. Canja is feminine in Portuguese ("na Canja", doc-47).

Starts once chore/canja-code has landed.

Integration branch: chore/canja-domain

Docs to update: canja-console's page docs, where they show the texts; doc-8.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 No page, title or message says lume, in either language
- [x] #2 The shared link Console shows and copies starts with https://garrafeira.canja.pt/
- [x] #3 The links to the legal texts go to canja.pt
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
1. Every text that says lume says Canja, with its capital (doc-47 keeps `canja` for the logo, and Console's bar shows the name as text): the tab titles, `index.html`, the bar, sign-in, agents, errors and refusals, in both languages. The Portuguese agrees with a feminine name: "Entrar na Canja", "a Canja", "da própria Canja". The form of address ("você") stays.
2. The shared link's fixed prefix becomes `garrafeira.canja.pt/`, which the link shown on Wines and Shared link, and the one copied, are built from.
3. `legalUrl` gives `https://canja.pt/<language>/<text>`.
4. The unit tests expect the new texts and addresses, and the end-to-end tests' API sends email as Canja.
5. The page docs, patterns and conventions that show these texts and addresses change with them.
6. Unchanged: the look, and the tests' database and its roles, which CANJA-441 renames.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- `chore/canja-domain` didn't exist in this repo; created from `main`, where chore/canja-code has landed.
- The docs give `canja.pt` addresses as production's, which is true once CANJA-420 lands with this branch.
- Console's Portuguese still says "Cellar", as `docs/patterns/language.md` has it, where doc-47 says "Garrafeira": not in this task, left to the user.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-console/pull/99
<!-- SECTION:FINAL_SUMMARY:END -->
