---
id: CANJA-435
title: New Pages projects build Console and the site
status: In Progress
assignee: []
created_date: '2026-12-26T20:20:02Z'
updated_date: '2026-12-27T04:53:31Z'
field_updated_at:
  content: '2026-12-27T04:53:31.684Z'
  status: '2026-12-27T04:53:31.683Z'
labels:
  - canja-infra
dependencies:
  - CANJA-434
  - CANJA-400
  - CANJA-401
  - CANJA-402
  - CANJA-403
  - CANJA-404
type: chore
ordinal: 356000
workflow_history:
  - at: '2026-12-26T20:20:03Z'
    status: To Do
  - at: '2026-12-27T04:53:31Z'
    from: To Do
    status: In Progress
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
A Pages project's `pages.dev` address can't be changed, and whether a project keeps building a renamed repo isn't documented. So `canja-console` and `canja-site` are made beside `lume-console` and `lume-site`, as new resources: changing the name in place would replace the project that serves production.

Starts once chore/canja-names has landed with CANJA-400 to CANJA-408 and CANJA-434: landing earlier would send production to images not yet published.

No domain moves here. A new project may not build until the next push, so this lands on its own and each project's production build is seen before CANJA-436 starts. While both build a repo, their checks share a name, and `record-deployment.sh` may record either; that ends with CANJA-436.

Its criteria are seen in production after the landing. Before the merge, the Terraform plan and the rendered charts are read for them.

Integration branch: chore/canja-names

Docs to update: canja-infra `docs/README.md` (Console, The site).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The two new projects have a production build of each repo's main, and open on their pages.dev addresses
- [ ] #2 Today's addresses are still served by the old projects
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `terraform/cloudflare.tf`: add two `cloudflare_pages_project` resources, `canja_console` and `canja_site`, named `canja-console` and `canja-site` and built from the renamed repos. Their build settings and variables equal the old projects'.
- `lume-console`, `lume-site`, their domains and their DNS records are left as they are, so the plan should be 2 to add, 0 to change, 0 to destroy.
- The old resources are not turned into a `for_each` with the new ones: CANJA-436 deletes them, and moving their addresses in the state would put the projects that serve production in this plan.
- `docs/README.md` (Console, The site): the two projects of each repo, and which one serves the domain.
<!-- SECTION:PLAN:END -->
