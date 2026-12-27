---
id: CANJA-409
title: The folders on this Mac are called canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:39Z'
updated_date: '2026-12-26T20:20:09Z'
field_updated_at:
  content: '2026-12-26T20:20:09.533Z'
labels:
  - canja-backlog
dependencies:
  - CANJA-434
  - CANJA-436
  - CANJA-400
  - CANJA-401
  - CANJA-402
  - CANJA-403
  - CANJA-404
  - CANJA-405
  - CANJA-406
  - CANJA-407
  - CANJA-408
type: chore
ordinal: 330000
workflow_history:
  - at: '2026-12-26T18:52:39Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The checkouts move from `~/projects/cantilevr/lume/lume-*` to `~/projects/cantilevr/canja/canja-*`, after chore/canja-names has landed. Done from a session outside the folder, with no other session open; no pull request besides the documents, so its status is moved by hand if none is needed.

What depends on the path: git worktrees (`lume-backlog-372`, and one more of lume-cellar's), the `cantilevr` plugin's marketplace, whose path is in `~/.claude/settings.json`, the parent `CLAUDE.md`, which is in no repo, `BACKLOG_CWD=../lume-backlog` there and in the task skill, and Claude's memory and past sessions, kept by path under `~/.claude/projects/`. Several checkouts hold branches with commits that were never pushed, and `lume-brand/private/` is in no repo at all: folders are moved, never cloned again, and each repo's branches are listed before and after.

Docs to update: doc-11 and the skills, in its own pull request.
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
