---
id: CANJA-434
title: 'canja-infra: the repo uses the new names'
status: To Do
assignee: []
created_date: '2026-12-26T20:20:02Z'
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
- [ ] #1 A CANJA- pull request passes its checks and moves its task, and a LUME- title is refused
- [ ] #2 Its workflows and scripts name no lume-* repo or LUME_BOT_* secret, and its README and docs name none except for what still runs under that name
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
