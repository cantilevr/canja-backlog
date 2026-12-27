---
id: CANJA-401
title: 'canja-api: the repo uses the new names'
status: Done
assignee: []
created_date: '2026-12-26T18:52:36Z'
updated_date: '2026-12-27T04:00:14Z'
field_updated_at:
  status: '2026-12-27T04:00:14.064Z'
  content: '2026-12-27T04:00:14.064Z'
labels:
  - canja-api
dependencies:
  - CANJA-400
type: chore
ordinal: 322000
workflow_history:
  - at: '2026-12-26T18:52:36Z'
    status: To Do
  - at: '2026-12-27T03:49:40Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T03:58:53Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T04:00:14Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The repo is now `canja-api` (CANJA-396) and tasks are `CANJA-<n>` (CANJA-397). Its commit rule, pull request template, Renovate prefix, workflows (task status, the bot's secrets, the patterns that tell a task branch), scripts, `CLAUDE.md`, README and docs follow. Its release records the version under `environments/production/canja-api`, which CANJA-400 creates on the integration branch, so that merges first. Names in its own code and its packages change later, in chore/canja-code and the version tasks.

The pull request's first commit, before it opens, holds the new `report-task-status.yml` and commit rule: with the old ones, opening it reports nothing and its title is refused. If `main` moves first, the branch is rebased and rebuilt with `gh workflow run release.yml --ref chore/canja-names -f branch=chore/canja-names`; without `--ref`, GitHub runs `main`'s old file.

Integration branch: chore/canja-names

Docs to update: canja-api `README.md` and `docs/`, where they name a repo or a task id.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A CANJA- pull request passes its checks and moves its task, and a LUME- title is refused
- [x] #2 Its workflows, scripts, README and docs name no lume-* repo or LUME_BOT_* secret
- [x] #3 A merge publishes ghcr.io/cantilevr/canja-api and records its version in canja-infra
- [x] #4 PACKAGES_READ_TOKEN and the cluster can pull the new image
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
2. `release.yml` records in `canja-infra` with canja-bot's new secrets, and refuses `canja-*` task branches. `record-version.sh` writes `environments/production/canja-api/values.yaml`, under the `CANJA-<n>` of the title. The image takes its name from the repo, so nothing sets it.
3. `renovate.json`'s prefix, `version.yml`'s comment and the image's local tag in `check.yml` follow.
4. `CLAUDE.md`, the README and the docs name the repos, the platform and the tasks as they are now.
5. Unchanged: the packages and their files (CANJA-380, CANJA-381); and the code's own names, the jar, settings, headers and prefixes (CANJA-411, CANJA-412).
6. Check: `record-version.sh` run against a local copy of canja-infra, commitlint on both prefixes, the workflows' YAML, and a list of every lume left. After the merge: the image, the version recorded, and a pull with the packages token and from the cluster.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The docs call the platform Canja, except where they quote what the product shows today: the emails, the agents' texts, the spec's title and the database (CANJA-421, CANJA-422, CANJA-412).
- The packages keep their names and `clients/` and `emails/` are untouched (CANJA-380, CANJA-381, CANJA-383).
- This merge also publishes `@cantilevr/lume-api-client` 7.0.1, with nothing in it changed. `scripts/clients.sh` compares `x-held-outside-accounts` with an unquoted right side, which bash reads as a pattern, so that client looks changed at every release. It was so before this task, and CANJA-381 removes the comparison.
- Until chore/canja-names lands, a rebuild needs `--ref chore/canja-names`, as the task says; `docs/patterns/testing.md` gives the command for after it.
- The release this merge makes writes to `environments/production/canja-api` on canja-infra's `chore/canja-names`, where CANJA-400 made it.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-api/pull/158
<!-- SECTION:FINAL_SUMMARY:END -->
