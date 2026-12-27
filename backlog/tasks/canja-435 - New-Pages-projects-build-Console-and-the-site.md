---
id: CANJA-435
title: New Pages projects build Console and the site
status: Done
assignee: []
created_date: '2026-12-26T20:20:02Z'
updated_date: '2026-12-27T05:01:19Z'
field_updated_at:
  status: '2026-12-27T05:01:19.674Z'
  content: '2026-12-27T05:01:19.674Z'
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
  - at: '2026-12-27T04:58:06Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T05:01:19Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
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
- [x] #1 The two new projects have a production build of each repo's main, and open on their pages.dev addresses
- [x] #2 Today's addresses are still served by the old projects
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `terraform/cloudflare.tf`: add two `cloudflare_pages_project` resources, `canja_console` and `canja_site`, named `canja-console` and `canja-site` and built from the renamed repos. Their build settings and variables equal the old projects'.
- `lume-console`, `lume-site`, their domains and their DNS records are left as they are: the Terraform plan is 2 to add, 1 to change, 0 to destroy, and the change is not this task's (see the notes).
- The old resources are not turned into a `for_each` with the new ones: CANJA-436 deletes them, and moving their addresses in the state would put the projects that serve production in this plan.
- `docs/README.md` (Console, The site): the two projects of each repo, and which one serves the domain.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The plan's one change, `cloudflare_r2_bucket_lifecycle.files`, only swaps the order of the bucket's two rules. Earlier pull requests' plans show it too (#57, #58).
- `canja-console.pages.dev` and `canja-site.pages.dev` did not answer before this, so the names look free. If one is taken, Cloudflare adds a suffix; the real address is the project's `subdomain`.
- On its `pages.dev` address Console should open but not load data or sign in: the API allows only `https://console.lumeserve.com` as its web origin. This was read from the configuration, not tested.
- Until CANJA-436, each push and pull request in the two repos builds in both projects.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/62
<!-- SECTION:FINAL_SUMMARY:END -->
