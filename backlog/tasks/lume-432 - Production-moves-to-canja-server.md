---
id: LUME-432
title: Production moves to canja-server
status: To Do
assignee: []
created_date: '2026-12-26T18:52:46Z'
updated_date: '2026-12-26T20:20:15Z'
field_updated_at:
  content: '2026-12-26T20:20:15.120Z'
labels:
  - lume-infra
dependencies:
  - LUME-439
type: chore
ordinal: 353000
workflow_history:
  - at: '2026-12-26T18:52:46Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The move itself, with production offline for a few hours, as the user agreed. Each step is checked before the next, and the user runs what changes a cluster or needs the age key:

1. LUME-438 lands: the API and Cellar stop.
2. The rows of every table are counted. A last backup is made, and a dump without owners or grants (`--no-owner --no-privileges`), kept in the backups bucket.
3. Argo CD's application controller on the old server is scaled to 0, then the server is switched off. It isn't deleted.
4. LUME-439 merges and lands, and the user runs `bootstrap/apply.sh` on canja-server.
5. The dump is restored into the empty `canja` database as `canja_owner`, who must own everything: erasing history and seeing past row security depend on it.
6. This task's pull request sets the API's and Cellar's replicas back to 1, and lands.

**The way back:** revert `main` first, then switch the old server on and start its controller. Switched on while `main` holds the new names, the old Argo CD would delete its database. What was written on canja-server since would be lost, so the checks are made at once.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md`; doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Every table has the same number of rows as when the API stopped
- [ ] #2 Signing in, changing a wine, a catalogue, a photo upload and an agent work, and the change is in the history
- [ ] #3 Every alert's query returns data from canja-server, and logs and uptime checks arrive
- [ ] #4 A backup made on canja-server is restored to a scratch database and read
- [ ] #5 The old server is off, with its disk kept
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
