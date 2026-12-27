---
id: CANJA-436
title: Console and the site move to the new Pages projects
status: In Progress
assignee: []
created_date: '2026-12-26T20:20:03Z'
updated_date: '2026-12-27T05:13:59Z'
field_updated_at:
  content: '2026-12-27T05:13:59.207Z'
  status: '2026-12-27T05:13:59.207Z'
labels:
  - canja-infra
dependencies:
  - CANJA-435
type: chore
ordinal: 357000
workflow_history:
  - at: '2026-12-26T20:20:03Z'
    status: To Do
  - at: '2026-12-27T05:13:59Z'
    from: To Do
    status: In Progress
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The domains leave `lume-console` and `lume-site` and join `canja-console` and `canja-site`, and the old projects are deleted. Cloudflare may refuse a domain that is still attached elsewhere, so the order in the apply matters, and a short interruption is fine. Cloudflare has been known to refuse to delete a project with many deployments, and `lume-console` has many: if it does, its deployments are deleted first. Starts once CANJA-435 has landed and both new projects have built.

Its criteria are seen in production after the landing. Before the merge, the Terraform plan and the rendered charts are read for them.

Integration branch: chore/canja-names

Docs to update: canja-infra `docs/README.md` (Console, The site).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Console and the site are served by the new projects on today's addresses
- [ ] #2 A push to either repo's main builds, and its deployment shows in that repo
- [ ] #3 The old projects are gone
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `terraform/cloudflare.tf`: `cloudflare_pages_domain.console` and `.site`, and the two CNAMEs, take their project from `canja_console` and `canja_site`. The resources `console` and `site` (`lume-console`, `lume-site`) are removed.
- Order in the apply: changing a domain's project replaces the domain, and Terraform destroys before it creates, so the domain leaves the old project before it joins the new one. The old project is destroyed only after its domain is, since the domain depends on it in the state. No `create_before_destroy`: Cloudflare may refuse a domain that is still attached elsewhere.
- `docs/README.md` (Console, The site): the new projects only.
<!-- SECTION:PLAN:END -->
