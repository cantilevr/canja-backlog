---
id: CANJA-437
title: Terraform's state is in canja-terraform-state
status: Done
assignee: []
created_date: '2026-12-26T20:20:03Z'
updated_date: '2026-12-28T16:02:21Z'
field_updated_at:
  status: '2026-12-28T16:02:21.177Z'
  content: '2026-12-28T16:02:21.177Z'
labels:
  - canja-infra
dependencies:
  - CANJA-420
type: chore
ordinal: 358000
workflow_history:
  - at: '2026-12-26T20:20:03Z'
    status: To Do
  - at: '2026-12-28T15:24:53Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T16:01:13Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T16:02:21Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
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
- [x] #1 The pull request's plan, on the new bucket, shows no change
- [x] #2 The apply after landing changes nothing and writes to the new bucket
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- The user makes the bucket `canja-terraform-state` (EU jurisdiction, private) and one R2 token that reads and writes objects in both it and `lume-terraform-state`, then puts the token in the repo's Actions secrets and in `.env`. `main` keeps working on the old bucket with it.
- `terraform.tfstate` is copied to the new bucket, with a copy kept aside, and the two are compared.
- Only then is the backend's change pushed: `bucket = "canja-terraform-state"` in `terraform/versions.tf`; the key, endpoint and lock file stay. Its CI plan reads the new bucket.
- Update `.env.example` and `docs/README.md` (One-time steps, Terraform's state).
- Nothing else lands in this repo until this has. Just before landing, with no run in progress, the state is copied again and compared.
- After landing, a checkout already initialised on the old bucket runs `terraform -chdir=terraform init -reconfigure`, never `-migrate-state`, which would offer to copy the old state over the live one.
- The old bucket stays until CANJA-433.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The backend's change is held back until the state is copied: before that, a plan would fail, or, on an empty bucket, propose creating everything again.
- The user asked Claude to run the copies. The first, on 2026-12-28 (serial 62, 86 resources), was read back from the new bucket and is byte for byte the same.
- Every plan, on the old bucket too, swaps the order of `cloudflare_r2_bucket_lifecycle.files`'s two rules, and applying it doesn't clear it. The move didn't cause it. It is CANJA-114's, so the user decided to leave it alone here.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/70
<!-- SECTION:FINAL_SUMMARY:END -->
