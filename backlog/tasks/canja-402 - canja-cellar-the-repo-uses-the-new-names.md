---
id: CANJA-402
title: 'canja-cellar: the repo uses the new names'
status: To Do
assignee: []
created_date: '2026-12-26T18:52:36Z'
updated_date: '2026-12-26T20:20:06Z'
field_updated_at:
  content: '2026-12-26T20:20:06.943Z'
labels:
  - canja-cellar
dependencies:
  - CANJA-400
type: chore
ordinal: 323000
workflow_history:
  - at: '2026-12-26T18:52:37Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The repo is now `canja-cellar` (CANJA-396) and tasks are `CANJA-<n>` (CANJA-397). Its commit rule, pull request template, Renovate prefix, workflows (task status, the bot's secrets, the patterns that tell a task branch), scripts, `CLAUDE.md`, README and docs follow. Its release records the version under `environments/production/canja-cellar`, which CANJA-400 creates on the integration branch, so that merges first. Names in its own code and its packages change later, in chore/canja-code and the version tasks.

The pull request's first commit, before it opens, holds the new `report-task-status.yml` and commit rule: with the old ones, opening it reports nothing and its title is refused. If `main` moves first, the branch is rebased and rebuilt with `gh workflow run release.yml --ref chore/canja-names -f branch=chore/canja-names`; without `--ref`, GitHub runs `main`'s old file. The end-to-end tests keep running the lume-api image until the version tasks change them (CANJA-385, CANJA-387).

Integration branch: chore/canja-names

Docs to update: canja-cellar `README.md` and `docs/`, where they name a repo or a task id.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A CANJA- pull request passes its checks and moves its task, and a LUME- title is refused
- [ ] #2 Its workflows, scripts, README and docs name no lume-* repo or LUME_BOT_* secret
- [ ] #3 A merge publishes ghcr.io/cantilevr/canja-cellar and records its version in canja-infra
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
