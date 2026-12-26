---
id: LUME-430
title: Files, backups and state are in canja buckets
status: To Do
assignee: []
created_date: '2026-12-26T18:52:45Z'
labels:
  - lume-infra
dependencies:
  - LUME-420
type: chore
ordinal: 351000
workflow_history:
  - at: '2026-12-26T18:52:45Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
R2 can't rename a bucket: `canja-files`, `canja-db-backups` and `canja-terraform-state` are new, and what is in the files and state buckets is copied. The backups bucket starts empty, for LUME-431's database; the old backups stay until LUME-433.

Files are copied, `files.canja.pt` and the API switch, then what was uploaded in between is copied. Terraform's state moves with a copy kept aside, and with no run in progress. Nothing old is deleted here.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md` (Terraform's state, Files, Backups).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Every object in lume-files is in canja-files, with the same size and type
- [ ] #2 Every photo and logo loads, and a new upload works
- [ ] #3 Terraform runs on the new state bucket, and its plan shows no change
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
