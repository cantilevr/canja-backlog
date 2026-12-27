---
id: CANJA-397
title: Tasks are CANJA-<n>
status: Done
assignee: []
created_date: '2026-12-26T18:52:35Z'
updated_date: '2026-12-27T03:09:30Z'
field_updated_at:
  status: '2026-12-27T03:09:30.378Z'
  content: '2026-12-27T03:09:30.378Z'
labels:
  - canja-backlog
dependencies:
  - CANJA-396
type: chore
ordinal: 318000
workflow_history:
  - at: '2026-12-26T18:52:35Z'
    status: To Do
  - at: '2026-12-27T02:57:22Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T03:04:42Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T03:09:30Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3, 4, 5], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Backlog.md reads one prefix only, and has no command to change it. With `CANJA` set and the old files left as they are, it finds none of the old tasks, starts again at CANJA-1 and refuses a dependency on an old task (tried on 2.0.6). So every task changes, keeping its number. Editing the files by hand worked in a clone: 392 tasks opened, and the next one was CANJA-395.

One scripted change to the files, an exception to changing tasks only through the CLI: the prefix in `backlog/config.yml`; task file names and ids; every `LUME-<n>` in tasks, drafts, milestones, the archive and documents; the repo labels; the commit rule, with Renovate's prefix in `renovate.json`. The rest of a finished task's text stays as it was. No other task changes while it runs, and no doc pull request is open.

Git history, old pull requests and old branches keep `LUME-`.

Docs to update: README, doc-6, doc-7.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Every task opens as CANJA-<n> with its number, status, milestone, dependencies, criteria and notes as before
- [x] #2 The next task created takes the next number
- [x] #3 The task checks pass, with canja-* repo labels
- [x] #4 A commit titled CANJA-<n> passes and one titled LUME-<n> is refused
- [x] #5 The README says that LUME-<n> in older commits and pull requests is CANJA-<n>
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
1. One script, run once and not kept, changes `backlog/`: `task_prefix` and the repo labels in `config.yml`; each task's file name, id and repo label, the archive's and the drafts' included; and every task reference with a number, in tasks, drafts, milestones, the archive and documents. Dates, statuses, notes and line order are not touched.
2. In task text, the old prefix with no task number stays: the commit rule quoted by finished tasks, the no-task prefix, and old branch names. They say what was true, or, in the rename's own tasks, name the old prefix on purpose.
3. `commitlint.config.mjs` takes only the new prefix, and `renovate.json` uses it. The other scripts and workflows keep taking both, until CANJA-410.
4. README, doc-6, doc-7 and the skills give the new ids, branches and repo labels. The README says what an old id in a commit is.
5. Check by comparing every task's JSON before and after, field by field; creating a task in a copy; running the task checks and commitlint; and merging a status commit made on `main` after the branch was cut, since the workflow edits this task's file under its old name while the pull request is open.

This pull request's commits and title already use the new prefix: its own commit rule refuses the old one.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The code repos still refuse the new prefix in commits: each takes it with its own rename task, whose first commit changes its rule.
- An old id is no longer found: `backlog task view` with the old prefix answers "not found". `CLAUDE.md` in the folder above the repos, which is in no repo, names it and changes by hand when this merges.
- Two finished tasks (276 and 315) are quoted by commit subject; those quotes keep the old prefix, as the commits do.
- GitHub does not follow the rename of this task's file, which the In Review commit edits on `main`, and reported a conflict that git merges cleanly; `main` was merged into the branch.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-backlog/pull/118
<!-- SECTION:FINAL_SUMMARY:END -->
