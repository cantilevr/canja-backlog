---
id: CANJA-403
title: 'canja-console: the repo uses the new names'
status: Done
assignee: []
created_date: '2026-12-26T18:52:37Z'
updated_date: '2026-12-27T04:15:09Z'
field_updated_at:
  status: '2026-12-27T04:15:09.342Z'
  content: '2026-12-27T04:15:09.342Z'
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
  - at: '2026-12-27T04:13:27Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T04:15:09Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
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
2. `release.yml`'s task branches, `renovate.json`'s prefix and `version.yml`'s comment follow. No workflow here uses the bot's secrets.
3. `CLAUDE.md`, the README and the docs name the repos, the platform and the tasks as they are now.
4. Unchanged: the packages (CANJA-388), the end-to-end tests' API image (CANJA-387), what people read (chore/canja-domain), and the code's, scripts' and tests' own names (chore/canja-code).
5. Check: commitlint on both prefixes, the release's branch pattern, the workflows' YAML, and a list of every lume left. After the merge: the release.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The docs call the platform Canja, except where they quote what people read today, such as the tab titles (chore/canja-domain), or a name in use.
- `e2e/` still runs the `lume-api` image, whose newest version stays 7.0.0 now that the API publishes as `canja-api`. `docs/patterns/testing.md` said it was the running milestone's latest, and now says this. CANJA-387 changes the image.
- Until chore/canja-names lands, a rebuild needs `--ref chore/canja-names`.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-console/pull/95
<!-- SECTION:FINAL_SUMMARY:END -->
