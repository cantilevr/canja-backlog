---
id: CANJA-438
title: Production stops, ready to move
status: To Do
assignee: []
created_date: '2026-12-26T20:20:03Z'
updated_date: '2026-12-26T20:27:39Z'
field_updated_at:
  content: '2026-12-26T20:27:39.465Z'
labels:
  - canja-infra
dependencies:
  - CANJA-431
type: chore
ordinal: 359000
workflow_history:
  - at: '2026-12-26T20:20:04Z'
    status: To Do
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
- [ ] #1 Neither the API nor Cellar has a pod, and the database still runs
- [ ] #2 The plan destroys nothing
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
