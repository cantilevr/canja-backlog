---
id: CANJA-408
title: 'canja-brand: the repo uses the new names'
status: Done
assignee: []
created_date: '2026-12-26T18:52:38Z'
updated_date: '2026-12-27T04:38:40Z'
field_updated_at:
  status: '2026-12-27T04:38:40.228Z'
  content: '2026-12-27T04:38:40.228Z'
labels:
  - canja-brand
dependencies:
  - CANJA-398
  - CANJA-399
type: chore
ordinal: 329000
workflow_history:
  - at: '2026-12-26T18:52:39Z'
    status: To Do
  - at: '2026-12-27T04:35:12Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T04:37:14Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T04:38:40Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The repo is now `canja-brand` (CANJA-396) and tasks are `CANJA-<n>` (CANJA-397). Its commit rule, pull request template, Renovate prefix, workflows (task status, the bot's secrets, the patterns that tell a task branch), scripts, `CLAUDE.md`, README and docs follow. It holds the brand's files, which already say Canja. `private/` is kept out of git and stays untouched; `git clean -x` is never run here.

The pull request's first commit, before it opens, holds the new `report-task-status.yml` and commit rule: with the old ones, opening it reports nothing and its title is refused.

Integration branch: chore/canja-names

Docs to update: canja-brand `README.md` and `docs/`, where they name a repo or a task id.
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
3. `CLAUDE.md`, the README and `RULES.md` name the repos as they are now.
4. Unchanged: the brand's files and boards. `private/` isn't in git and isn't touched.
5. Check: commitlint on both prefixes, and a search for every lume left.
<!-- SECTION:PLAN:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-brand/pull/5
<!-- SECTION:FINAL_SUMMARY:END -->
