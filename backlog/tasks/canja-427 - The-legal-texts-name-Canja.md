---
id: CANJA-427
title: The legal texts name Canja
status: Done
assignee: []
created_date: '2026-12-26T18:52:44Z'
updated_date: '2026-12-28T13:29:09Z'
field_updated_at:
  status: '2026-12-28T13:29:09.514Z'
  content: '2026-12-28T13:29:09.514Z'
labels:
  - canja-site
dependencies:
  - CANJA-426
  - CANJA-412
  - CANJA-417
  - CANJA-418
type: chore
ordinal: 348000
workflow_history:
  - at: '2026-12-26T18:52:44Z'
    status: To Do
  - at: '2026-12-28T12:53:06Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T13:28:56Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T13:29:09Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The terms, the privacy policy, the data processing agreement and the list of services: the platform's name, its addresses, `privacidade@canja.pt`, the agents' address, and the names of cookies and stored items, which CANJA-412, CANJA-417 and CANJA-418 changed. What they promise doesn't change. Their date does.

Starts once chore/canja-code has landed.

Integration branch: chore/canja-domain

Docs to update: doc-20.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 No legal text says lume or lumeserve.com, in either language
- [x] #2 Every cookie and stored item they list exists under that name in the apps, and none is missing
- [x] #3 The user approved the texts in both languages
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
1. The four legal texts say Canja in both languages, feminine in Portuguese (doc-47: "a Canja", "na Canja"), with the words around it agreeing. What they promise doesn't change.
2. Their addresses move to canja.pt: the agents' address is `api.canja.pt/mcp`, the session cookie is sent to every `canja.pt` address, and the catalogues' cookies are on `garrafeira.canja.pt` (CANJA-420).
3. The contact in `src/provider.ts` becomes `privacidade@canja.pt`; the texts, the footer and the home read it.
4. The privacy policy's table of what's kept on the device takes the names in the code: `canja_session`, `canja.lastAccount`, `canja.language`, `canja_lang` and `canja_cart`; `sidebar_state` stays. Each is checked against canja-api, canja-console and canja-cellar, with its lifetime, and those apps are searched for any other.
5. All eight files carry the same new `updated`, since each changes.
6. The end-to-end tests expect the new names and addresses. The four page docs change with the texts.
7. The user reads and approves the texts in both languages before the pull request is ready for review.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The texts' addresses become true when CANJA-420 lands with this branch.
- No test looks for the old name: `docs/patterns/testing.md` says no test reads the texts' prose, so a search of the repo checks it.
- `package.json`'s own name still says `lume-site`; it isn't a legal text, so it stays out of this task.
- Open, for the user: whether the texts' product names (Cellar, Console) follow doc-47.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-site/pull/27
<!-- SECTION:FINAL_SUMMARY:END -->
