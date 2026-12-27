---
id: CANJA-436
title: Console and the site move to the new Pages projects
status: Done
assignee: []
created_date: '2026-12-26T20:20:03Z'
updated_date: '2026-12-27T12:27:51Z'
field_updated_at:
  status: '2026-12-27T05:20:35.354Z'
  content: '2026-12-27T12:27:51.943Z'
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
  - at: '2026-12-27T05:19:26Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T05:20:35Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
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
- [x] #1 Console and the site are served by the new projects on today's addresses
- [x] #2 A push to either repo's main builds, and its deployment shows in that repo
- [x] #3 The old projects are gone
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
CANJA-436's second pull request. The first, #63, moved the domains to `canja-console` and `canja-site`; this one deletes the old projects.

- `terraform/cloudflare.tf`: remove `cloudflare_pages_project.console` and `.site` (`lume-console`, `lume-site`). Nothing refers to them any more.
- `docs/README.md` (Console, The site): remove the two paragraphs about the old projects.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The task has said Done since #63 merged, with every criterion ticked, and the workflow never moves a task back (doc-6, Task status). #2 and #3 are not true until this has landed, so CANJA-409 waits for that.
- #63 is in production: after about a minute of 522 while Cloudflare activated the domains, `console.lumeserve.com` and `lumeserve.com` answer 200, and Console signs in.
- Deleting a project deletes its past deployments and its `pages.dev` address.
- Cloudflare may refuse to delete a project with many deployments, and the provider only calls the project's delete. Then only this apply fails, and both addresses stay up: the domains and CNAMEs have no change in this plan. The old deployments are deleted by hand, through Cloudflare's API or dashboard, and the apply is run again (`gh run rerun <run> --failed -R cantilevr/canja-infra`).
- The plan's change to `cloudflare_r2_bucket_lifecycle.files` only swaps the order of its two rules, as in earlier plans (#57, #58, #62, #63).
- The Sentry project stays `lume-console`; it is not part of this task.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/63
<!-- SECTION:FINAL_SUMMARY:END -->
