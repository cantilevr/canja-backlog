---
id: CANJA-431
title: canja-server is ready, and empty
status: To Do
assignee: []
created_date: '2026-12-26T18:52:45Z'
updated_date: '2026-12-26T20:20:14Z'
field_updated_at:
  content: '2026-12-26T20:20:14.747Z'
labels:
  - canja-infra
dependencies:
  - CANJA-430
type: chore
ordinal: 352000
workflow_history:
  - at: '2026-12-26T18:52:46Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The server's own name is its Kubernetes node's, and the database's storage is tied to that node, so production moves to a new server instead of renaming in place. `canja-server` is made from the same code and is the same size as `lume-server`, with an empty cluster: nothing is deployed to it, so it can't take traffic, run jobs or send email.

It gets certificate authorities of its own, named canja: the old ones carry lume in their name and can't be replaced. The SSH key is shared, since Hetzner refuses the same key twice. If nbg1 has no such server free, fsn1 is the fallback. Terraform gets no Kubernetes resources on it yet; CANJA-439 does that.

The second server costs about 11 EUR a month until CANJA-433, also while the old one is off. Starts once CANJA-430 has landed. Its criteria are seen in production after the landing. Before the merge, the Terraform plan and the rendered charts are read for them.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md` (Hetzner Cloud, The database).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 canja-server's node is ready under that name, and Terraform's own certificate signs in to it
- [ ] #2 Only its Kubernetes port is open, as on the old server
- [ ] #3 The plan leaves lume-server and its certificates unchanged, and production still runs on it
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
