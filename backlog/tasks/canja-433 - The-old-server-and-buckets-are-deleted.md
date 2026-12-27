---
id: CANJA-433
title: The old server and buckets are deleted
status: To Do
assignee: []
created_date: '2026-12-26T18:52:46Z'
updated_date: '2026-12-26T20:20:15Z'
field_updated_at:
  content: '2026-12-26T20:20:15.300Z'
labels:
  - canja-infra
dependencies:
  - CANJA-432
type: chore
ordinal: 354000
workflow_history:
  - at: '2026-12-26T18:52:46Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
After at least a week on canja-server with its backups working. Everything to delete is listed as it is that day, and only what the user approves is deleted: `lume-server`, its certificate authorities and tokens, and the buckets `lume-files`, `lume-db-backups` and `lume-terraform-state`.

It takes more than one landing: the server's delete protection and the certificates' `prevent_destroy` are turned off first, and a bucket is emptied before it is deleted. The last dump is kept as long as the user wants it.

Its criteria are seen in production after the landing. Before the merge, the Terraform plan and the rendered charts are read for them.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md`; doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Only canja-server and the canja-* buckets are left, with nothing deleted that the user didn't approve
- [ ] #2 Production ran throughout, and the last plan shows no change
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
