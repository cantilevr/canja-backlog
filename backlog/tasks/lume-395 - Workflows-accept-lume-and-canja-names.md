---
id: LUME-395
title: Workflows accept lume and canja names
status: To Do
assignee: []
created_date: '2026-12-26T18:52:34Z'
updated_date: '2026-12-26T20:20:05Z'
field_updated_at:
  content: '2026-12-26T20:20:05.510Z'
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

- A task is found by its number, under the prefix `backlog/config.yml` has at that moment: LUME-397's own pull request sends one id throughout, while the files change under it.
- `send-task-status.yml` asks for a token for `lume-backlog` by name, and `land-milestone.sh` names `lume-infra` to move it last.
- No canja repo or task exists yet, so this is checked by running the scripts, and seen for real in LUME-397 and at the landing.

Docs to update: doc-6, only what is true while both names are accepted.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The scripts, run with a lume-* and a canja-* repo and with a LUME- and a CANJA- id, do the same for both
- [ ] #2 The task checks accept lume-* and canja-* repo labels
- [ ] #3 Landing finds repos of either name and moves the infra repo last
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
