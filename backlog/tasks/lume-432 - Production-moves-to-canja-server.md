---
id: LUME-432
title: Production moves to canja-server
status: To Do
assignee: []
created_date: '2026-12-26T18:52:46Z'
labels:
  - lume-infra
dependencies:
  - LUME-431
type: chore
ordinal: 353000
workflow_history:
  - at: '2026-12-26T18:52:46Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Writes stop on the old server, its database is copied to `canja`, and the tunnel sends traffic to the new one. It is tried once on a copy first, which also gives the length of the interruption. The way back, until LUME-433, is to send traffic to the old server again; what was written since would be lost, so the checks are made at once. The user approves the moment of the switch.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md`; doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Every table has the same number of rows as when writes stopped
- [ ] #2 Signing in, changing a wine, a catalogue, a photo upload and an agent work, and the change is in the history
- [ ] #3 A backup made on canja-server is restored to a scratch database and read
- [ ] #4 Uptime checks, alerts and logs come from the new server
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
