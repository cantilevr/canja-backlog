---
id: CANJA-409
title: The folders on this Mac are called canja
status: Done
assignee: []
created_date: '2026-12-26T18:52:39Z'
updated_date: '2026-12-27T14:49:46Z'
field_updated_at:
  status: '2026-12-27T14:49:46.586Z'
  content: '2026-12-27T14:49:46.586Z'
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
  - at: '2026-12-27T12:49:44Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T14:49:17Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T14:49:46Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The checkouts move from `~/projects/cantilevr/lume/lume-*` to `~/projects/cantilevr/canja/canja-*`, after chore/canja-names has landed. Done from a session outside the folder, with no other session open; no pull request besides the documents, so its status is moved by hand if none is needed.

What depends on the path: git worktrees (`lume-backlog-372`, and one more of lume-cellar's), the `cantilevr` plugin's marketplace, whose path is in `~/.claude/settings.json`, the parent `CLAUDE.md`, which is in no repo, `BACKLOG_CWD=../lume-backlog` there and in the task skill, and Claude's memory and past sessions, kept by path under `~/.claude/projects/`. Several checkouts hold branches with commits that were never pushed, and `lume-brand/private/` is in no repo at all: folders are moved, never cloned again, and each repo's branches are listed before and after.

Docs to update: doc-11 and the skills, in its own pull request.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Every checkout is under ~/projects/cantilevr/canja/, with the same branches and untracked files as before, and fetches from its new address
- [x] #2 A session in any repo loads the cantilevr skills, the parent CLAUDE.md and its memory
- [x] #3 The git worktrees still work, or were removed with the user's approval
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- A script moves the checkouts, run by the user in a plain terminal with every Claude session closed: a session can't move the folder it runs in, and a running one can rewrite `~/.claude.json`. It is a one-off, so it is not committed.
- It moves the whole folder and renames each checkout, repairs both git worktrees, points each remote at the repo's new address, updates the parent `CLAUDE.md` and Claude's settings, and renames Claude's memory and session folders. It lists branches, tags, stashes and untracked files before and after and compares them. It deletes nothing, and backs up what it changes outside the folder.
- Documents: doc-11 (Layout, Agents, Setup) and the `cantilevr:task` skill use the new folders, and doc-6 no longer lists the folders as not renamed yet. This merges after the move, since the skills load from the checkout.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The script was tested on a copy: clones of six repos with a sibling worktree, one outside the folder, ignored files and a copy of the settings.
- A worktree whose folder is missing is reported and left alone, and the rest of the move completes. The review found that it stopped the script halfway.
- Both existing worktrees are kept. `lume-backlog-372`'s pull request is merged; the one of canja-cellar's in `/private/tmp` has uncommitted changes.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-backlog/pull/121
<!-- SECTION:FINAL_SUMMARY:END -->
