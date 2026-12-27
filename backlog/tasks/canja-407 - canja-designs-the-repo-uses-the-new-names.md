---
id: CANJA-407
title: 'canja-designs: the repo uses the new names'
status: Done
assignee: []
created_date: '2026-12-26T18:52:38Z'
updated_date: '2026-12-27T04:33:26Z'
field_updated_at:
  status: '2026-12-27T04:33:26.703Z'
  content: '2026-12-27T04:33:26.703Z'
labels:
  - canja-designs
dependencies:
  - CANJA-398
  - CANJA-399
type: chore
ordinal: 328000
workflow_history:
  - at: '2026-12-26T18:52:38Z'
    status: To Do
  - at: '2026-12-27T04:31:23Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T04:32:56Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T04:33:26Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The repo is now `canja-designs` (CANJA-396) and tasks are `CANJA-<n>` (CANJA-397). Its commit rule, pull request template, Renovate prefix, workflows (task status, the bot's secrets, the patterns that tell a task branch), scripts, `CLAUDE.md`, README and docs follow. The viewer's own titles change here too. The designs' texts that say lume (`src/console/text.ts`) wait for the new brand's designs, and the package it takes changes in the version tasks.

The pull request's first commit, before it opens, holds the new `report-task-status.yml` and commit rule: with the old ones, opening it reports nothing and its title is refused.

Integration branch: chore/canja-names

Docs to update: canja-designs `README.md` and `docs/`, where they name a repo or a task id.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A CANJA- pull request passes its checks and moves its task, and a LUME- title is refused
- [x] #2 Its workflows, scripts, README and docs name no lume-* repo or LUME_BOT_* secret
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
1. The first commit, before this opens, holds the commit rule and `report-task-status.yml`, so the title passes and the task moves.
2. `renovate.json`'s prefix follows. This repo has no release, no bot secrets and no task-branch pattern.
3. `CLAUDE.md` and the README name the repos and the platform as they are now.
4. The viewer's own titles: the page's title, its heading and the apps' names.
5. `package.json`'s own name, since no later task covers it.
6. Unchanged: the designs' texts in `src/console/text.ts` (the new brand's designs) and the tokens package (the version tasks).
7. Check: commitlint on both prefixes, the build, the viewer in a browser, and a list of every lume left.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The repo holds no designs now, so the viewer shows only that. Its titles were checked in a browser on a copy with one sample design.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-designs/pull/17
<!-- SECTION:FINAL_SUMMARY:END -->
