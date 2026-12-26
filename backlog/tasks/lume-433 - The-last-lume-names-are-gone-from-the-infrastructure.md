---
id: LUME-433
title: The last lume names are gone from the infrastructure
status: To Do
assignee: []
created_date: '2026-12-26T18:52:46Z'
labels:
  - lume-infra
dependencies:
  - LUME-432
type: chore
ordinal: 354000
workflow_history:
  - at: '2026-12-26T18:52:46Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
After at least a week on canja-server with its backups working. Everything to delete is listed as it is that day, and only what the user approves is deleted: `lume-server` (with its delete protection), its volumes, and the buckets `lume-files`, `lume-db-backups` and `lume-terraform-state`. The labels left in Terraform, Cloudflare, Grafana and Hetzner say canja, renamed in place wherever the provider can, with no resource that holds data replaced.

Whether `lumeserve.com` is renewed is the user's choice, asked here: once it expires, anyone can register it.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md`; doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Only canja-server and the canja-* buckets are left
- [ ] #2 No resource in Terraform, Cloudflare, Grafana or Hetzner is named lume, apart from the lumeserve.com zone if it is kept
- [ ] #3 Production ran throughout, and Terraform's plan shows no change
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
