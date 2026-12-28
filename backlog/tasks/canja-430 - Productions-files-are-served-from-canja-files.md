---
id: CANJA-430
title: Production's files are served from canja-files
status: Done
assignee: []
created_date: '2026-12-26T18:52:45Z'
updated_date: '2026-12-28T16:36:22Z'
field_updated_at:
  status: '2026-12-28T16:36:22.977Z'
  content: '2026-12-28T16:36:22.977Z'
labels:
  - canja-infra
dependencies:
  - CANJA-443
type: chore
ordinal: 351000
workflow_history:
  - at: '2026-12-26T18:52:45Z'
    status: To Do
  - at: '2026-12-28T16:30:06Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T16:33:28Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T16:36:22Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
`files.canja.pt` and the API switch from `lume-files` to `canja-files`, whose copy CANJA-443 made. Photos fail to load while the domain moves. The API reads its keys only when it starts, and may start before Terraform has written the new ones, so once the apply has succeeded the user restarts its pod. What was uploaded since the first copy is then copied too. `lume-files` stays until CANJA-433.

Starts once the files are copied (CANJA-443). Its criteria are seen in production after the landing. Before the merge, the Terraform plan is read for them.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md` (Files).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Every photo and logo loads, and a new upload works
- [x] #2 No object in lume-files is missing from canja-files
- [x] #3 The plan destroys no bucket
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Move `files.canja.pt`, the bucket's custom domain, from `lume-files` to `canja-files`. A custom domain's bucket can't be changed in place, so Terraform deletes and creates it, and photos fail to load in between.
- Give the API `canja-files`: `canja.files.bucket` in its values, and the token `canja-files`'s keys in `lume-api-terraform`.
- Leave `lume-files` and its CORS rule, lifecycle rules and token as they are, until CANJA-433.
- Update `docs/README.md` (Files).
- Take `r2_endpoint` from `canja-files`, so nothing outside `lume-files`'s own resources refers to it. The value is the same.
- After the landing, in this order:
  1. The apply succeeds, and Argo CD shows `lume-api` synced at the landed commit and healthy, with `CANJA_FILES_BUCKET` as `canja-files` in the Deployment.
  2. Restart the API: `kubectl -n lume rollout restart deployment/lume-api`, then `kubectl -n lume rollout status deployment/lume-api`. The old pod serves until the new one is ready.
  3. Copy what was uploaded to `lume-files` since the first copy (#2), with #71's two temporary tokens.
  4. Check #1.
  5. The user deletes both temporary tokens and `keys.env`.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The apply and Argo CD's sync finish in either order, and the API reads its keys only when it starts. Synced first, a pod can have the new bucket with the old keys; restarted before the sync, the old bucket with the new keys. In both, uploads fail. So the restart waits for both.
- Until the API has the new bucket, uploads still go to `lume-files` while `files.canja.pt` reads `canja-files`, so those photos don't show until the second copy. That is why the copy comes after the restart.
- Cloudflare takes a few minutes to activate a custom domain, and the apply doesn't wait for it. A resolver that asks for `files.canja.pt` while its record is gone can remember that for up to 30 minutes.
- Copying again is safe: every key holds a random UUID, so a newer file is never replaced by an older one. A file deleted since in `canja-files` may come back unused, and the API's daily sweeps delete it.
- The first copy, in CANJA-443, was 2 objects, compared by size, content and type.
- `canja-api`'s `docs/configuration.md` gets the new bucket names in a pull request of its own, as `CANJA-0`: a second one on this task would mark it Done early.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/72
<!-- SECTION:FINAL_SUMMARY:END -->
