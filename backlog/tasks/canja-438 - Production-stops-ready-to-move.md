---
id: CANJA-438
title: Production stops, ready to move
status: Done
assignee: []
created_date: '2026-12-26T20:20:03Z'
updated_date: '2026-12-28T18:16:22Z'
field_updated_at:
  status: '2026-12-28T18:16:22.408Z'
  content: '2026-12-28T18:16:22.408Z'
labels:
  - canja-infra
dependencies:
  - CANJA-431
type: chore
ordinal: 359000
workflow_history:
  - at: '2026-12-26T20:20:04Z'
    status: To Do
  - at: '2026-12-28T18:05:47Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T18:08:31Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T18:16:22Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The first of the move's three landings; the user has agreed that production is offline for a few hours, and approves the moment. It is reviewed beforehand, and merged and landed only when CANJA-439's and CANJA-432's pull requests are ready too, so production isn't offline while they are written.

It sets the API's and Cellar's replicas to 0, by a commit because Argo CD undoes a change made by hand. It also takes the old cluster's Kubernetes resources out of Terraform's state without destroying them (`removed` blocks), since Terraform couldn't reach them once the old server is off, and their provider moves to the new one in CANJA-439.

Its criteria are seen in production after the landing. Before the merge, the Terraform plan and the rendered charts are read for them.

Integration branch: chore/canja-infrastructure

Docs to update: none, as it describes a passing state.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Neither the API nor Cellar has a pod, and the database still runs
- [x] #2 The plan destroys nothing
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Set the API's and Cellar's replicas to 0 in production's values. Argo CD undoes a change made by hand, so it is a commit.
- Replace the old cluster's 10 Kubernetes resources in Terraform (3 namespaces, 7 Secrets) with `removed` blocks that don't destroy them: Terraform forgets them, and the cluster keeps them.
- Leave the provider on `lume-server`: it moves in CANJA-439.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The database users' passwords stay in Terraform. Removing them would destroy them, and the way back (CANJA-432) needs the old cluster's to stay valid.
- `local.db_owner`, `local.db_app` and the tunnel token's data source are unused until CANJA-439, which is stacked on this branch.
- From the landing until the move ends, "API unreachable" and "lume-cellar unreachable" page the user as `urgent`. The user silences both in Grafana just before landing, with the matcher `alertname =~ ".* unreachable"`, since CANJA-439 renames the second to "canja-cellar unreachable". The silence ends once production is back.
- `docs/README.md` doesn't change: it would describe a passing state, as the task says.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/74
<!-- SECTION:FINAL_SUMMARY:END -->
