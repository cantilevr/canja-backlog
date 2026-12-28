---
id: CANJA-440
title: The remaining labels say canja
status: Done
assignee: []
created_date: '2026-12-26T20:20:04Z'
updated_date: '2026-12-28T20:34:02Z'
field_updated_at:
  status: '2026-12-28T20:34:02.193Z'
  content: '2026-12-28T20:34:02.193Z'
labels:
  - canja-infra
dependencies:
  - CANJA-433
type: chore
ordinal: 361000
workflow_history:
  - at: '2026-12-26T20:20:04Z'
    status: To Do
  - at: '2026-12-28T20:23:31Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T20:33:35Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T20:34:02Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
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
- [x] #1 No resource in Terraform, Cloudflare, Grafana or Hetzner is named lume, apart from the lumeserve.com zone if it is kept
- [x] #2 Metrics, logs, traces, uptime checks and alerts still arrive
- [x] #3 The last plan shows no change
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `grafana.stack` signs in with `canja-terraform` and synthetic monitoring's new token.
- Delete the old Grafana resources, which nothing uses any more: the access policies `lume-alloy` and `lume-synthetic-monitoring` with their tokens, the first synthetic monitoring installation, the service account `lume-terraform` with its token, the contact points `lume-email` and `lume-urgent`, and IRM's integration `lume-urgent`.
- Drop the `moved` blocks, now applied.
- `docs/README.md` and `docs/conventions.md` name only canja.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The first landing (#78, 2026-12-28) renamed the rest, and made these resources' canja versions.
- `lumeserve.com` isn't renewed: the user's choice, 2026-12-28. It is paid until 2027-11-26, and its zone stays in Cloudflare until then, outside Terraform.
- Hetzner's project is renamed to `canja` by hand, by the user.

Before the merge, seen by the user in Grafana:

- A test of the contact points `canja-email` and `canja-urgent` arrives.
- The tokens `canja-alloy` and `canja-synthetic-monitoring` were used in the last few minutes, and the `lume-*` ones not since about 20:25 UTC on 2026-12-28; the new ones went live at 20:20.
- Hetzner's project is renamed.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/79
<!-- SECTION:FINAL_SUMMARY:END -->
