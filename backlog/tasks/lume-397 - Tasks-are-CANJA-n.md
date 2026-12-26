---
id: LUME-397
title: Tasks are CANJA-<n>
status: To Do
assignee: []
created_date: '2026-12-26T18:52:35Z'
updated_date: '2026-12-26T20:20:05Z'
field_updated_at:
  content: '2026-12-26T20:20:05.862Z'
labels:
  - lume-backlog
dependencies:
  - LUME-396
type: chore
ordinal: 318000
workflow_history:
  - at: '2026-12-26T18:52:35Z'
    status: To Do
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
- [ ] #1 Every task opens as CANJA-<n> with its number, status, milestone, dependencies, criteria and notes as before
- [ ] #2 The next task created takes the next number
- [ ] #3 The task checks pass, with canja-* repo labels
- [ ] #4 A commit titled CANJA-<n> passes and one titled LUME-<n> is refused
- [ ] #5 The README says that LUME-<n> in older commits and pull requests is CANJA-<n>
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
