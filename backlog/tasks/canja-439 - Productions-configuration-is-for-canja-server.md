---
id: CANJA-439
title: Production's configuration is for canja-server
status: To Do
assignee: []
created_date: '2026-12-26T20:20:04Z'
updated_date: '2026-12-26T20:27:39Z'
field_updated_at:
  content: '2026-12-26T20:27:39.805Z'
labels:
  - canja-infra
dependencies:
  - CANJA-429
  - CANJA-430
  - CANJA-431
type: chore
ordinal: 360000
workflow_history:
  - at: '2026-12-26T20:20:04Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The move's second landing. **It merges only after CANJA-438 has landed and the old server is off with its Argo CD controller stopped (CANJA-432):** the old Argo CD follows the same `main`, and would start everything under the new names there too, with an empty database.

It is written, reviewed and its secrets encrypted before CANJA-438 lands, stacked on CANJA-438's branch; its plan is read again once CANJA-438 has landed.

The Kubernetes provider points to canja-server. The namespace, charts, Argo CD applications, services, the database cluster `canja-db`, the database `canja` and its roles `canja_app` and `canja_owner` take their names, and with them everything that names them: the secrets made by Terraform and by `bootstrap/`, `ghcr-pull`, Cellar's `CANJA_API_URL`, the network policy, the tunnel's service addresses, and the alert queries that filter on the namespace or a container. A rule with no data counts as fine, so a missed one is never noticed.

The database backs up to a new bucket, `canja-db-backups`. The API and Cellar stay at 0 replicas, so the API can't fill the new database before the data is copied. The encrypted secrets hold the namespace, so the user encrypts them again.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md` (Secrets, The database, Backups, configuration, The tunnel, Alerts); doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The rendered charts, bootstrap scripts and alert queries name no lume namespace, service, container, database or role
- [ ] #2 The plan replaces nothing that holds data, and leaves the old server and buckets as they are
- [ ] #3 The API and Cellar have 0 replicas
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
