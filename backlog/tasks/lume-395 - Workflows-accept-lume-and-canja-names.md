---
id: LUME-395
title: Workflows accept lume and canja names
status: To Do
assignee: []
created_date: '2026-12-26T18:52:34Z'
labels:
  - lume-backlog
dependencies: []
type: chore
ordinal: 316000
workflow_history:
  - at: '2026-12-26T18:52:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
lume is becoming Canja: every repo, package, task and name in the code moves to the new name, git history aside. The repos, the task prefix and the bot change one after the other, so for a while both names are in use. The task status, doc updates, landing and commit workflows, `scripts/check-tasks.sh` and the other scripts take either, so none of them stops in between. LUME-410 removes the old names again.

Docs to update: doc-6, only what is true while both names are accepted.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A task pull request moves its task and has its docs applied, from a lume-* or a canja-* repo, with a LUME- or a CANJA- id
- [ ] #2 The task checks accept lume-* and canja-* repo labels
- [ ] #3 Landing works on repos of either name
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
