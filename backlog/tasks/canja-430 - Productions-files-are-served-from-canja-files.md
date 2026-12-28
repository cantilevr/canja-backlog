---
id: CANJA-430
title: Production's files are served from canja-files
status: In Progress
assignee: []
created_date: '2026-12-26T18:52:45Z'
updated_date: '2026-12-28T16:30:06Z'
field_updated_at:
  content: '2026-12-28T16:30:06.241Z'
  status: '2026-12-28T16:30:06.241Z'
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
- [ ] #1 Every photo and logo loads, and a new upload works
- [ ] #2 No object in lume-files is missing from canja-files
- [ ] #3 The plan destroys no bucket
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Move `files.canja.pt`, the bucket's custom domain, from `lume-files` to `canja-files`. A custom domain's bucket can't be changed in place, so Terraform deletes and creates it, and photos fail to load in between.
- Give the API `canja-files`: `canja.files.bucket` in its values, and the token `canja-files`'s keys in `lume-api-terraform`.
- Leave `lume-files` and its CORS rule, lifecycle rules and token as they are, until CANJA-433.
- Update `docs/README.md` (Files).
- After the landing, in order: the apply succeeds; the API's pod is restarted; the files uploaded to `lume-files` since the first copy are copied; the criteria are checked.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The API's pod restarts by itself when Argo CD syncs the new bucket's name, and may do so before the apply has written the new keys. It would then have the new bucket with the old keys, and uploads would fail until it is restarted.
- Copying again is safe: every key holds a random UUID, so a newer file is never replaced by an older one. A file deleted since in `canja-files` may come back unused, and the API's daily sweeps delete it.
- The first copy, in CANJA-443, was 2 objects, compared by size, content and type.
- `canja-api`'s `docs/configuration.md` gets the new bucket names in a pull request of its own, as `CANJA-0`: a second one on this task would mark it Done early.
<!-- SECTION:NOTES:END -->
