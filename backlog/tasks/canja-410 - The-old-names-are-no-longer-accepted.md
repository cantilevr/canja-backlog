---
id: CANJA-410
title: The old names are no longer accepted
status: Done
assignee: []
created_date: '2026-12-26T18:52:39Z'
updated_date: '2026-12-27T15:06:45Z'
field_updated_at:
  status: '2026-12-27T15:06:45.224Z'
  content: '2026-12-27T15:06:45.224Z'
labels:
  - canja-backlog
dependencies:
  - CANJA-398
  - CANJA-409
type: chore
ordinal: 331000
workflow_history:
  - at: '2026-12-26T18:52:39Z'
    status: To Do
  - at: '2026-12-27T14:51:54Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T14:58:29Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T15:06:45Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Takes back what CANJA-395 allowed, once every repo uses the new names and chore/canja-names has landed. The `LUME_BOT_*` secrets are listed and deleted with the user's approval.

Starts once CANJA-436 has landed too.

Docs to update: doc-6.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The workflows, scripts and rulesets accept canja names only
- [x] #2 No LUME_BOT_* secret is left
- [x] #3 A task goes from draft pull request to Done, docs applied, with only the new names
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `chore/canja-names` has landed in every code repo, and each one's `main` already takes `CANJA-<n>` only, so what is left is in this repo, the rulesets and the organisation's secrets.
- Scripts and workflows here take `canja-<n>/` branches, `CANJA-<n>` tasks and `canja-*` repos only. `task-id.sh`, which turned one prefix into the other, is deleted; `move-task.sh` and the docs job check the id themselves. `send-task-status.yml` takes the `CANJA_BOT_*` secrets only, and they are required.
- doc-6's "While lume becomes Canja" keeps only what is not renamed yet.
- Settings, changed with the user's approval: the ruleset "main and integration branches" stops excluding `lume-*/*` in the eight repos that have it, and the organisation's `LUME_BOT_CLIENT_ID` and `LUME_BOT_PRIVATE_KEY` are deleted.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The code repos need no change: nothing on their `main` accepts an old name.
- The review found two leftovers of CANJA-395 with no job left, both removed: the docs job's `task` output, and the step that worked out this repo's name.
- `canja-infra`'s old branch `lume-114/match-lifecycle-rule-order` (7298451, from pull request 35, closed without merging) was deleted on GitHub before the ruleset change, with the user's approval.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-backlog/pull/122
<!-- SECTION:FINAL_SUMMARY:END -->
