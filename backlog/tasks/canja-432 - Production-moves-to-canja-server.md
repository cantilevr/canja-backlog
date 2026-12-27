---
id: CANJA-432
title: Production moves to canja-server
status: To Do
assignee: []
created_date: '2026-12-26T18:52:46Z'
updated_date: '2026-12-26T20:27:40Z'
field_updated_at:
  content: '2026-12-26T20:27:40.144Z'
labels:
  - canja-infra
dependencies:
  - CANJA-438
  - CANJA-439
type: chore
ordinal: 353000
workflow_history:
  - at: '2026-12-26T18:52:46Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The move itself, with production offline for a few hours, as the user agreed. Each step is checked before the next, and the user runs what changes a cluster or needs the age key:

1. CANJA-438 lands: the API and Cellar stop.
2. The rows of every table are counted. A last backup is made, and a dump without owners or grants (`--no-owner --no-privileges`), kept in the backups bucket.
3. Argo CD's application controller on the old server is scaled to 0, then the server is switched off. It isn't deleted.
4. CANJA-439 merges and lands, and the user runs `bootstrap/apply.sh` on canja-server.
5. The dump is restored into the empty `canja` database as `canja_owner`, who must own everything: erasing history and seeing past row security depend on it.
6. This task's pull request, prepared before step 1, sets the API's and Cellar's replicas back to 1, and lands.

**The way back**, in this order:

1. Switch canja-server off: it serves the same tunnel and follows the same `main`.
2. On `main`, undo CANJA-439 and set the replicas to 1, but keep CANJA-438's `removed` blocks and the `canja-db-backups` bucket.
3. Switch the old server on and run the apply again, since the one from the push fails while that server is off.
4. Start its Argo CD controller.

What was written on canja-server since would be lost, so the checks are made at once.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md`; doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Every table has the same number of rows as when the API stopped
- [ ] #2 Signing in, changing a wine, a catalogue, a photo upload and an agent work, and the change is in the history
- [ ] #3 Every metric and label an alert's query reads has data from canja-server, apart from failed job runs, which exist only once a job has failed; logs and uptime checks arrive
- [ ] #4 A backup made on canja-server is restored to a scratch database and read
- [ ] #5 The old server is off, with its disk kept
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
