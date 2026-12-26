---
id: LUME-431
title: canja-server runs everything, beside the old server
status: To Do
assignee: []
created_date: '2026-12-26T18:52:45Z'
labels:
  - lume-infra
dependencies:
  - LUME-429
  - LUME-430
type: chore
ordinal: 352000
workflow_history:
  - at: '2026-12-26T18:52:46Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The server's own name is its Kubernetes node's, the database's storage is tied to that node, and a namespace can't be renamed. So a new server, `canja-server`, is made beside `lume-server` rather than renaming in place: the same size, set up from the same code, with the namespace `canja`, the database cluster `canja-db`, the database `canja` and the roles of LUME-429. It takes no traffic yet, and must not send email, run the nightly jobs on real files or write over the old server's backups.

The certificates and keys the old cluster uses stay in place until LUME-433. A second server costs about 11 EUR a month while both run.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md` (Hetzner Cloud, The database).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 canja-server runs Argo CD, the API, Cellar, an empty canja database, monitoring and the tunnel's connector, all healthy
- [ ] #2 Its database backs up to canja-db-backups
- [ ] #3 Production still runs on lume-server, untouched, and gets no traffic, jobs or email from the new one
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
