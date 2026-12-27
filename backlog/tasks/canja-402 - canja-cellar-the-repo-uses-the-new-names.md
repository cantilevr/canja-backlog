---
id: CANJA-402
title: 'canja-cellar: the repo uses the new names'
status: Done
assignee: []
created_date: '2026-12-26T18:52:36Z'
updated_date: '2026-12-27T04:06:12Z'
field_updated_at:
  status: '2026-12-27T04:06:12.706Z'
  content: '2026-12-27T04:06:12.706Z'
labels:
  - canja-cellar
dependencies:
  - CANJA-400
type: chore
ordinal: 323000
workflow_history:
  - at: '2026-12-26T18:52:37Z'
    status: To Do
  - at: '2026-12-27T04:01:21Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T04:04:58Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T04:06:12Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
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
- [x] #1 A CANJA- pull request passes its checks and moves its task, and a LUME- title is refused
- [x] #2 Its workflows, scripts, README and docs name no lume-* repo or LUME_BOT_* secret
- [x] #3 A merge publishes ghcr.io/cantilevr/canja-cellar and records its version in canja-infra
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
2. `release.yml` records in `canja-infra` with canja-bot's new secrets. `record-version.sh` writes `environments/production/canja-cellar/values.yaml`, under the `CANJA-<n>` of the title. The image takes its name from the repo, so nothing sets it.
3. `rebuild-target.sh`'s task branches, `renovate.json`'s prefix and `version.yml`'s comment follow.
4. `CLAUDE.md`, the README and the docs name the repos, the platform and the tasks as they are now.
5. Unchanged: the packages (CANJA-386), the end-to-end tests' API image (CANJA-385), and the code's own names: the `x-lume-*` headers, `LUME_API_URL`, the Sentry release and the end-to-end project (chore/canja-code); and the chart's name.
6. Check: `record-version.sh` run against a local copy of canja-infra, commitlint on both prefixes, the workflows' YAML, and a list of every lume left. After the merge: the image and the version recorded.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The docs call the platform Canja, except where they quote what buyers see today, such as "Made with lume" (CANJA-425), or a name the code uses (CANJA-418).
- `e2e/` still runs the `lume-api` image, whose newest version stays 7.0.0 now that the API publishes as `canja-api`; CANJA-385 changes it.
- Until chore/canja-names lands, a rebuild needs `--ref chore/canja-names`, as the task says; `docs/conventions.md` gives the command for after it.
- The release this merge makes writes to `environments/production/canja-cellar` on canja-infra's `chore/canja-names`, where CANJA-400 made it.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-cellar/pull/52
<!-- SECTION:FINAL_SUMMARY:END -->
