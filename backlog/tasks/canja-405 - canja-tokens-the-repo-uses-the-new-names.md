---
id: CANJA-405
title: 'canja-tokens: the repo uses the new names'
status: To Do
assignee: []
created_date: '2026-12-26T18:52:37Z'
updated_date: '2026-12-26T20:20:08Z'
field_updated_at:
  content: '2026-12-26T20:20:08.424Z'
labels:
  - canja-tokens
dependencies:
  - CANJA-398
  - CANJA-399
type: chore
ordinal: 326000
workflow_history:
  - at: '2026-12-26T18:52:38Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The repo is now `canja-tokens` (CANJA-396) and tasks are `CANJA-<n>` (CANJA-397). Its commit rule, pull request template, Renovate prefix, workflows (task status, the bot's secrets, the patterns that tell a task branch), scripts, `CLAUDE.md`, README and docs follow. Its pull request carries `no-release`: nothing it publishes changes. Names in its own code and its packages change later, in chore/canja-code and the version tasks.

The pull request's first commit, before it opens, holds the new `report-task-status.yml` and commit rule: with the old ones, opening it reports nothing and its title is refused. If `main` moves first, the branch is rebased and rebuilt with `gh workflow run release.yml --ref chore/canja-names -f branch=chore/canja-names`; without `--ref`, GitHub runs `main`'s old file. (lume-tokens' workflow also asks for a bump.)

Integration branch: chore/canja-names

Docs to update: canja-tokens `README.md` and `docs/`, where they name a repo or a task id.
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
