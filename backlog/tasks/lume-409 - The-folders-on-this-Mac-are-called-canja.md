---
id: LUME-409
title: The folders on this Mac are called canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:39Z'
labels:
  - lume-backlog
dependencies:
  - LUME-400
  - LUME-401
  - LUME-402
  - LUME-403
  - LUME-404
  - LUME-405
  - LUME-406
  - LUME-407
  - LUME-408
type: chore
ordinal: 330000
workflow_history:
  - at: '2026-12-26T18:52:39Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The checkouts move from `~/projects/cantilevr/lume/lume-*` to `~/projects/cantilevr/canja/canja-*`, after chore/canja-names has landed. Done from a session outside the folder, with no other session open; no pull request besides the documents, so its status is moved by hand if none is needed.

What depends on the path: git worktrees (`lume-backlog-372`, and one more of lume-cellar's), the `cantilevr` plugin's marketplace, which loads from the checkout, the parent `CLAUDE.md`, which is in no repo, and Claude's memory and past sessions, kept by path under `~/.claude/projects/`. Several checkouts hold branches with commits that were never pushed, and `lume-brand/private/` is in no repo at all: folders are moved, never cloned again, and each repo's branches are listed before and after.

Docs to update: doc-11, in its own pull request.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Every checkout is under ~/projects/cantilevr/canja/, with the same branches and untracked files as before, and fetches from its new address
- [ ] #2 A session in any repo loads the cantilevr skills, the parent CLAUDE.md and its memory
- [ ] #3 The git worktrees still work, or were removed with the user's approval
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
