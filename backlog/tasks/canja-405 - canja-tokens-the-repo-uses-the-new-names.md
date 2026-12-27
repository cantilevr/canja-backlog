---
id: CANJA-405
title: 'canja-tokens: the repo uses the new names'
status: Done
assignee: []
created_date: '2026-12-26T18:52:37Z'
updated_date: '2026-12-27T04:24:46Z'
field_updated_at:
  status: '2026-12-27T04:24:46.816Z'
  content: '2026-12-27T04:24:46.816Z'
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
  - at: '2026-12-27T04:22:06Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T04:24:20Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T04:24:46Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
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
1. The first commit, before this opens, holds the commit rule and `report-task-status.yml`, so the title passes and the task moves. It opens with `no-release`: nothing published changes.
2. `release.yml`'s task branches and `renovate.json`'s prefix follow. No workflow here uses the bot's secrets.
3. `CLAUDE.md`, the README and the docs name the repos and the platform as they are now.
4. Unchanged: the package's name, address and description (CANJA-380), the comment that names it, and the build's own names (chore/canja-code).
5. Check: commitlint on both prefixes, the rebuild's branch pattern, the workflows' YAML, the built package before and after, and a list of every lume left. After the merge: that nothing was released.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- Until chore/canja-names lands, a rebuild needs `--ref chore/canja-names`, and a bump.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-tokens/pull/12
<!-- SECTION:FINAL_SUMMARY:END -->
