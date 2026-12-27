---
id: CANJA-407
title: 'canja-designs: the repo uses the new names'
status: To Do
assignee: []
created_date: '2026-12-26T18:52:38Z'
updated_date: '2026-12-26T20:20:09Z'
field_updated_at:
  content: '2026-12-26T20:20:09.159Z'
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
- [ ] #1 A CANJA- pull request passes its checks and moves its task, and a LUME- title is refused
- [ ] #2 Its workflows, scripts, README and docs name no lume-* repo or LUME_BOT_* secret
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
