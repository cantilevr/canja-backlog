---
id: CANJA-395
title: Workflows accept lume and canja names
status: Done
assignee: []
created_date: '2026-12-26T18:52:34Z'
updated_date: '2026-12-27T02:44:17Z'
field_updated_at:
  status: '2026-12-27T02:44:17.371Z'
  content: '2026-12-27T02:44:17.371Z'
labels:
  - canja-backlog
dependencies: []
type: chore
ordinal: 316000
workflow_history:
  - at: '2026-12-26T18:52:35Z'
    status: To Do
  - at: '2026-12-27T02:38:25Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T02:42:56Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T02:44:17Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
lume is becoming Canja: every repo, package, task and name in the code moves to the new name, git history aside. The repos, the task prefix and the bot change one after the other, so for a while both names are in use. The task status, doc updates, landing and commit workflows, `scripts/check-tasks.sh` and the other scripts take either, so none of them stops in between. CANJA-410 removes the old names again.

- A task is found by its number, under the prefix `backlog/config.yml` has at that moment: CANJA-397's own pull request sends one id throughout, while the files change under it.
- `send-task-status.yml` asks for a token for `lume-backlog` by name, and `land-milestone.sh` names `lume-infra` to move it last.
- No canja repo or task exists yet, so this is checked by running the scripts, and seen for real in CANJA-397 and at the landing.

Docs to update: doc-6, only what is true while both names are accepted.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The scripts, run with a lume-* and a canja-* repo and with a LUME- and a CANJA- id, do the same for both
- [x] #2 The task checks accept lume-* and canja-* repo labels
- [x] #3 Landing finds repos of either name and moves the infra repo last
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
1. `scripts/task-id.sh`, new: gives a task's id under the prefix `backlog/config.yml` has at that moment, from either prefix. `move-task.sh`, `mark-delivered.sh` and the docs job in `task-status.yml` use it, so an event sent as `LUME-<n>` finds `CANJA-<n>` once CANJA-397 has merged, and what they commit carries the current id.
2. `task-event.sh`: `lume-<n>/` and `canja-<n>/` branches, and either name for this repo.
3. `send-task-status.yml`: either branch name starts it. It takes this repo's name from `job.workflow_repository`, the repo the running workflow file is in, instead of writing it, both for the token and for the event.
4. `task-status.yml`: events from `lume-*` and `canja-*` repos; neither name of this repo gets a doc pull request for its own tasks.
5. `land-milestone.sh`: repos of either name, without this one, and the infra repo last. It reads its own repo's name from `GITHUB_REPOSITORY`, as `wait-docs-runs.sh` does.
6. `check-tasks.sh`: `lume-*` and `canja-*` repo labels. `commitlint.config.mjs`: `LUME-<n>:` and `CANJA-<n>:`.
7. doc-6: what is true while both names are accepted.
8. Check by running every changed script with both names, on a copy of this repo with each prefix, and landing against a stand-in for GitHub's API. Marking this pull request ready runs the changed `send-task-status.yml`.

The bot's secrets and its name stay as they are: CANJA-399 changes those.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- `job.workflow_repository` names the repo a reusable workflow's file is in, so `send-task-status.yml` follows the rename of this repo without knowing either name.
- An event keeps the prefix of its branch; `task-id.sh` turns it into the current one where the task is changed.
- CANJA-396 still breaks every call to `cantilevr/lume-backlog/...@main`, since GitHub does not redirect reusable workflows. This task cannot avoid that; the calls change in CANJA-401 to CANJA-408 and CANJA-434.
- `check-tasks.sh` still refuses a repo label `backlog/config.yml` does not list, so `canja-*` labels are usable once CANJA-397 adds them.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/lume-backlog/pull/117
<!-- SECTION:FINAL_SUMMARY:END -->
