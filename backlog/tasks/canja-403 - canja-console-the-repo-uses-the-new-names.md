---
id: CANJA-403
title: 'canja-console: the repo uses the new names'
status: In Progress
assignee: []
created_date: '2026-12-26T18:52:37Z'
updated_date: '2026-12-27T04:07:30Z'
field_updated_at:
  content: '2026-12-27T04:07:30.766Z'
  status: '2026-12-27T04:07:30.766Z'
labels:
  - canja-console
dependencies:
  - CANJA-398
  - CANJA-399
type: chore
ordinal: 324000
workflow_history:
  - at: '2026-12-26T18:52:37Z'
    status: To Do
  - at: '2026-12-27T04:07:30Z'
    from: To Do
    status: In Progress
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The repo is now `canja-console` (CANJA-396) and tasks are `CANJA-<n>` (CANJA-397). Its commit rule, pull request template, Renovate prefix, workflows (task status, the bot's secrets, the patterns that tell a task branch), scripts, `CLAUDE.md`, README and docs follow. Names in its own code and its packages change later, in chore/canja-code and the version tasks.

The pull request's first commit, before it opens, holds the new `report-task-status.yml` and commit rule: with the old ones, opening it reports nothing and its title is refused. The end-to-end tests keep running the lume-api image until the version tasks change them (CANJA-385, CANJA-387).

Integration branch: chore/canja-names

Docs to update: canja-console `README.md` and `docs/`, where they name a repo or a task id.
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

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
1. The first commit, before this opens, holds the commit rule and `report-task-status.yml`, so the title passes and the task moves.
2. `release.yml`'s task branches, `renovate.json`'s prefix and `version.yml`'s comment follow. No workflow here uses the bot's secrets.
3. `CLAUDE.md`, the README and the docs name the repos, the platform and the tasks as they are now.
4. Unchanged: the packages (CANJA-388), the end-to-end tests' API image (CANJA-387), what people read (chore/canja-domain), and the code's, scripts' and tests' own names (chore/canja-code).
5. Check: commitlint on both prefixes, the release's branch pattern, the workflows' YAML, and a list of every lume left. After the merge: the release.
<!-- SECTION:PLAN:END -->
