---
id: CANJA-436
title: Console and the site move to the new Pages projects
status: Done
assignee: []
created_date: '2026-12-26T20:20:03Z'
updated_date: '2026-12-27T05:20:35Z'
field_updated_at:
  status: '2026-12-27T05:20:35.354Z'
  content: '2026-12-27T05:20:35.355Z'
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
CANJA-436 takes two pull requests, landed one after the other. This is the first: it moves the domains. The second deletes `lume-console` and `lume-site`, once the domains are seen working on the new projects.

- `terraform/cloudflare.tf`: `cloudflare_pages_domain.console` and `.site`, and the two CNAMEs, take their project from `canja_console` and `canja_site`. The old projects stay.
- Changing a domain's project replaces the domain, and Terraform destroys before it creates, so it leaves the old project before it joins the new one. No `create_before_destroy`: Cloudflare may refuse a domain that is still attached elsewhere.
- `docs/README.md` (Console, The site): the new projects, and the old ones until they are deleted.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- Why two: Terraform attaches a domain to its new project, and updates its CNAME, only after deleting anything they depended on in the state. In one apply, Cloudflare refusing to delete a project with many deployments would leave the address down until those deployments were cleared.
- CANJA-435's projects both have a successful production build of `main` (`8b4114b`, `7ce7e26`) and answer 200 on `canja-console.pages.dev` and `canja-site.pages.dev`.
- Each domain is briefly attached to no project during the apply, and may answer errors until Cloudflare activates it on the new project.
- If Cloudflare still holds a domain when the new project asks for it, the apply fails there and is run again (`gh run rerun <run> --failed -R cantilevr/canja-infra`).
- The plan's change to `cloudflare_r2_bucket_lifecycle.files` only swaps the order of its two rules, as in earlier plans (#57, #58, #62).
- Merging this moves the task to Done and ticks every criterion, and the workflow never moves a task back (doc-6, Task status). #2 and #3 are not true until the second pull request has landed, so CANJA-409 waits for that, not for Done.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/63
<!-- SECTION:FINAL_SUMMARY:END -->
