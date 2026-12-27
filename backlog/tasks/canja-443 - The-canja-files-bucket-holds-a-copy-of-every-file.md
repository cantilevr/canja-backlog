---
id: CANJA-443
title: The canja-files bucket holds a copy of every file
status: To Do
assignee: []
created_date: '2026-12-26T20:20:36Z'
labels:
  - canja-infra
dependencies:
  - CANJA-437
type: chore
ordinal: 364000
workflow_history:
  - at: '2026-12-26T20:20:36Z'
    status: To Do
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
- [ ] #1 Every object in lume-files is in canja-files, with the same size and type
- [ ] #2 The plan destroys no bucket, and production still uses lume-files
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
