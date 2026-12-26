---
id: LUME-419
title: canja.pt is ready to use
status: To Do
assignee: []
created_date: '2026-12-26T18:52:42Z'
labels:
  - lume-infra
dependencies: []
type: chore
ordinal: 340000
workflow_history:
  - at: '2026-12-26T18:52:42Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The user registered `canja.pt` at Dynadot. By the user, with Claude's steps: add it to Cloudflare, point its nameservers there, let Terraform's token manage it, and add it as a sending domain in Resend (the free plan allows three). No pull request: its status is moved by hand. It can be done at any time.

Integration branch: chore/canja-domain

Docs to update: canja-infra `docs/README.md` (One-time steps), through LUME-420.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 canja.pt is active in Cloudflare
- [ ] #2 Terraform's token can change it
- [ ] #3 Resend shows it as verified
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
