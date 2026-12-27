---
id: CANJA-437
title: Terraform's state is in canja-terraform-state
status: To Do
assignee: []
created_date: '2026-12-26T20:20:03Z'
labels:
  - canja-infra
dependencies:
  - CANJA-420
type: chore
ordinal: 358000
workflow_history:
  - at: '2026-12-26T20:20:03Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Starts once chore/canja-domain has landed. R2 can't rename a bucket, so the state is copied to a new one. A push to `main` applies without asking, so an apply on an empty or old copy would create everything a second time.

In order: the user makes the bucket, and a token that reaches both buckets, since the pull request's plan and `main` share the same secrets; the state is copied, with a copy kept aside; the pull request changes the backend; nothing else lands in this repo until it has; the state is copied again just before landing, with no run in progress. The old bucket stays until CANJA-433. This lands before CANJA-430 starts.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md` (One-time steps, Terraform's state).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The pull request's plan, on the new bucket, shows no change
- [ ] #2 The apply after landing changes nothing and writes to the new bucket
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
