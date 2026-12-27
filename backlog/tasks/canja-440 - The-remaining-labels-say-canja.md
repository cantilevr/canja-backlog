---
id: CANJA-440
title: The remaining labels say canja
status: To Do
assignee: []
created_date: '2026-12-26T20:20:04Z'
updated_date: '2026-12-26T20:27:40Z'
field_updated_at:
  content: '2026-12-26T20:27:40.272Z'
labels:
  - canja-infra
dependencies:
  - CANJA-433
type: chore
ordinal: 361000
workflow_history:
  - at: '2026-12-26T20:20:04Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
What is left in Terraform, Cloudflare, Grafana and Hetzner with lume in its name. Most change in place; Terraform's own resource names move with `moved` blocks. Grafana's access policies, their tokens and the service account can't be renamed, and perhaps not its contact points either, which the notification policy uses: a new one is made and used first, and the old one is removed in a later landing, since the service account is the one Terraform signs in to Grafana with.

Whether `lumeserve.com` is renewed is the user's choice, asked here: once it expires, anyone can register it.

Its criteria are seen in production after the landing. Before the merge, the Terraform plan and the rendered charts are read for them.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md`.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No resource in Terraform, Cloudflare, Grafana or Hetzner is named lume, apart from the lumeserve.com zone if it is kept
- [ ] #2 Metrics, logs, traces, uptime checks and alerts still arrive
- [ ] #3 The last plan shows no change
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
