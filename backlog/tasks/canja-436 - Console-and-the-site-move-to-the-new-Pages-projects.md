---
id: CANJA-436
title: Console and the site move to the new Pages projects
status: To Do
assignee: []
created_date: '2026-12-26T20:20:03Z'
updated_date: '2026-12-26T20:27:40Z'
field_updated_at:
  content: '2026-12-26T20:27:40.399Z'
labels:
  - canja-infra
dependencies:
  - CANJA-435
type: chore
ordinal: 357000
workflow_history:
  - at: '2026-12-26T20:20:03Z'
    status: To Do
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
