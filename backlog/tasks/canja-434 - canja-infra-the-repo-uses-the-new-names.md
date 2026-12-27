---
id: CANJA-434
title: 'canja-infra: the repo uses the new names'
status: Done
assignee: []
created_date: '2026-12-26T20:20:02Z'
updated_date: '2026-12-27T03:41:59Z'
field_updated_at:
  status: '2026-12-27T03:41:59.768Z'
  content: '2026-12-27T03:41:59.768Z'
labels:
  - canja-infra
dependencies:
  - CANJA-398
  - CANJA-399
type: chore
ordinal: 355000
workflow_history:
  - at: '2026-12-26T20:20:02Z'
    status: To Do
  - at: '2026-12-27T03:30:44Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T03:34:27Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T03:41:59Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The repo is now `canja-infra` (CANJA-396) and tasks are `CANJA-<n>` (CANJA-397). Its commit rule, pull request template, Renovate prefix, workflows (task status, the bot's secrets), scripts, `CLAUDE.md`, README and docs follow. What it deploys is CANJA-400's and CANJA-435's.

The pull request's first commit, before it opens, holds the new `report-task-status.yml` and commit rule: with the old ones, opening it reports nothing and its title is refused.

Integration branch: chore/canja-names

Docs to update: canja-infra `README.md`, `docs/README.md`, `docs/conventions.md`.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A CANJA- pull request passes its checks and moves its task, and a LUME- title is refused
- [x] #2 Its workflows and scripts name no lume-* repo or LUME_BOT_* secret, and its README and docs name none except for what still runs under that name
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
2. `renovate.json`'s prefix, and `terraform.yml`'s bot secrets, take the new names.
3. `CLAUDE.md`, the README, the docs and `bootstrap/make-repo-secret.sh`'s usage name the repos, the platform, the bot and its secrets as they are now. A repo's name and a running app's are the same word here, so each use is read: the repo changes, and what runs in the cluster, the charts, the infrastructure's names, addresses and settings keep theirs.
4. Left to CANJA-400: the repo address Argo CD reads, its repository credential, the images, the `environments/production/` folders and the deploys shown in GitHub, with the docs of each. Left to CANJA-435: the Pages projects.
5. Check: this pull request's own checks and task status, commitlint on both prefixes, no change in the plan or the rendered charts, and a list of every lume left in the docs.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- A new resource's name starts with `canja-` from here on (`docs/conventions.md`), as CANJA-435 and CANJA-439 need; those made before keep `lume-`.
- The plan's one change, the order of the files bucket's two lifecycle rules, is on `main` too and comes from no file here.
- The pull request template named neither lume nor a prefix, so it is unchanged.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/58
<!-- SECTION:FINAL_SUMMARY:END -->
