---
id: CANJA-419
title: canja.pt is ready to use
status: To Do
assignee: []
created_date: '2026-12-26T18:52:42Z'
updated_date: '2026-12-26T20:20:11Z'
field_updated_at:
  content: '2026-12-26T20:20:11.687Z'
labels:
  - canja-infra
dependencies: []
type: chore
ordinal: 340000
workflow_history:
  - at: '2026-12-26T18:52:42Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The user registered `canja.pt` at Dynadot. By the user, with Claude's steps: add it to Cloudflare, delete the records Cloudflare copies from Dynadot, point its nameservers there, let Terraform's token manage it, and add it as a sending domain in Resend (the free plan allows three). No pull request: its status is moved by hand. It can be done at any time.

Resend needs its records in the zone before it verifies the domain. They are added by hand and listed in the task, since CANJA-420 has to import them: Cloudflare refuses a second copy.

Integration branch: chore/canja-domain

Docs to update: canja-infra `docs/README.md` (One-time steps), through CANJA-420.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 canja.pt is active in Cloudflare
- [ ] #2 Terraform's token can change it
- [ ] #3 Resend shows it as verified
- [ ] #4 The zone holds only the records listed in this task
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
