---
id: CANJA-428
title: The documents use canja.pt
status: Done
assignee: []
created_date: '2026-12-26T18:52:44Z'
updated_date: '2026-12-28T15:44:35Z'
field_updated_at:
  status: '2026-12-28T15:44:35.334Z'
  content: '2026-12-28T15:44:35.334Z'
labels:
  - canja-backlog
dependencies:
  - CANJA-420
type: chore
ordinal: 349000
workflow_history:
  - at: '2026-12-26T18:52:45Z'
    status: To Do
  - at: '2026-12-28T15:23:09Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T15:24:00Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T15:44:35Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The addresses on `lumeserve.com` in the documents and skills, once production is on `canja.pt`.

Docs to update: all that hold an address, in this task's own pull request.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 No document gives a lumeserve.com address as current
- [x] #2 Brand's open question on shared catalogues' address is closed: garrafeira.canja.pt
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Replace every current `lumeserve.com` address in the README and in Cellar, the Target architecture, the Glossary and the Development lifecycle with its `canja.pt` one, as the System overview lists them: `api.canja.pt`, `garrafeira.canja.pt` in place of `cellar.lumeserve.com`, and `canja.pt` for the site. Staging's planned addresses become `console.staging.canja.pt` and `api.staging.canja.pt`, as canja-console's conventions already say.
- Brand: add the shared catalogues' address to the Name table and remove its open question.
- Development lifecycle, "While lume becomes Canja": keep only what still has the old name.
- Leave finished tasks and completed milestones as they are: they record what was done then.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The skills under `plugin/skills/` hold no address, so none changes.
- What still has the old name was checked against `main` of the code repos: the database, its roles, and the cluster and infrastructure names.
- A reviewer with a fresh context had no findings.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-backlog/pull/134
<!-- SECTION:FINAL_SUMMARY:END -->
