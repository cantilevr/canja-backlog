---
id: CANJA-443
title: The canja-files bucket holds a copy of every file
status: Done
assignee: []
created_date: '2026-12-26T20:20:36Z'
updated_date: '2026-12-28T16:18:18Z'
field_updated_at:
  status: '2026-12-28T16:18:18.084Z'
  content: '2026-12-28T16:18:18.084Z'
labels:
  - canja-infra
dependencies:
  - CANJA-437
type: chore
ordinal: 364000
workflow_history:
  - at: '2026-12-26T20:20:36Z'
    status: To Do
  - at: '2026-12-28T16:14:33Z'
    from: To Do
    status: In Review
  - at: '2026-12-28T16:18:18Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
R2 can't rename a bucket, and changing its name in Terraform would destroy it. So `canja-files` is added beside `lume-files`, as new resources, with its allowed origins, lifecycle rules and a token of its own, and after the landing the objects are copied. Production keeps using `lume-files` until CANJA-430.

Starts once CANJA-437 has landed. Its criteria are seen in production after the landing. Before the merge, the Terraform plan is read for them.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md` (Files).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Every object in lume-files is in canja-files, with the same size and type
- [x] #2 The plan destroys no bucket, and production still uses lume-files
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Add, beside `lume-files` and as new resources, the bucket `canja-files` (EU jurisdiction), its CORS rule, its lifecycle rules and an account token of its own, `canja-files`, allowed only that bucket's objects. Same values as `lume-files`'s.
- Leave production on `lume-files`: `files.canja.pt`, the API's Secret and `canja.files.bucket` don't change until CANJA-430.
- Update `docs/README.md` (Files).
- After the landing, once the apply has succeeded, copy the files with the script below. It never deletes and never writes to `lume-files`. The user makes two temporary R2 tokens for it, and deletes them afterwards: **Object Read only** on `lume-files`, and **Object Read & Write** on `canja-files`. An R2 token has one permission for all its buckets, so a single one could write to production's.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- `canja-files`'s rules are written out again rather than shared, so CANJA-433 can delete `lume-files`'s resources whole.
- The new token isn't given to the API: CANJA-430 does that.
- Expect the new bucket's lifecycle rules to show in later plans as `lume-files`'s do: the provider's rule order, CANJA-114.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/71
<!-- SECTION:FINAL_SUMMARY:END -->
