---
id: CANJA-431
title: canja-server is ready, and empty
status: Done
assignee: []
created_date: '2026-12-26T18:52:45Z'
updated_date: '2026-12-28T17:41:12Z'
field_updated_at:
  status: '2026-12-28T17:41:12.336Z'
  content: '2026-12-28T17:41:12.336Z'
labels:
  - canja-infra
dependencies:
  - CANJA-430
type: chore
ordinal: 352000
workflow_history:
  - at: '2026-12-26T18:52:46Z'
    status: To Do
  - at: '2026-12-28T16:49:41Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T16:52:44Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T17:41:12Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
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
- [x] #1 canja-server's node is ready under that name, and Terraform's own certificate signs in to it
- [x] #2 Only its Kubernetes port is open, as on the old server
- [x] #3 The plan leaves lume-server and its certificates unchanged, and production still runs on it
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Add `canja-server` beside `lume-server`: the same size, place (`nbg1`), image and protections, with a firewall of its own, `canja-firewall`, open only on TCP 6443.
- Give it certificate authorities, a service account key and an admin client certificate of its own, named canja, and an output of its own for its kubeconfig, `canja_kubeconfig`.
- Make both servers' cloud-init from the same code, with the name as its only parameter.
- Share the SSH key. Add no Kubernetes resources: the provider stays on `lume-server` until CANJA-439.
- Update `docs/README.md` (Hetzner Cloud, The database).
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The certificates, firewall and server are written out again rather than looped over: the old ones' addresses in the state don't change, and CANJA-433 can delete them whole. Only cloud-init is shared.
- `lume-server` ignores its user data. Rendered with fake keys, before and after, it is byte for byte the same anyway, and `canja-server`'s is the same text with canja for lume.
- If `nbg1` has no such server free, the apply fails after making the certificates and firewall. Production isn't affected, but every later apply on `main` fails too until a pull request moves `canja-server` to `fsn1`.
- The server costs about 11 EUR a month from the landing until CANJA-433.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/73
<!-- SECTION:FINAL_SUMMARY:END -->
