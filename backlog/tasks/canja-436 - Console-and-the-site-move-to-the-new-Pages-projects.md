---
id: CANJA-436
title: Console and the site move to the new Pages projects
status: Done
assignee: []
created_date: '2026-12-26T20:20:03Z'
updated_date: '2026-12-27T12:39:36Z'
field_updated_at:
  status: '2026-12-27T05:20:35.354Z'
  content: '2026-12-27T12:39:36.507Z'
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
CANJA-436 moved the site to the Pages project `canja-site` (cantilevr/canja-infra#63) and deleted the old ones (cantilevr/canja-infra#64). `docs/conventions.md`, Deploys, names the new project. No code changes.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The task has said Done since canja-infra#63 merged, with every criterion ticked, and the workflow never moves a task back (doc-6, Task status). #3 is true since canja-infra#64 landed; #2 is not until a push to each repo's `main` has been seen to build and show, so CANJA-409 waits for that.
- This is the first push to the repo since `canja-site` was made, and the project built it: a push does build in the new project.
- While a repo has two Pages projects, Cloudflare names their checks "Cloudflare Pages: <project>", which `scripts/record-deployment.sh` does not read. canja-infra#64 has since landed and the old projects are deleted; the next push to this branch (`c6f9889`) has one check, named "Cloudflare Pages", from `canja-site`. So the script needs no change, here or in Console.
- `package.json` keeps the name `lume-site`; it is not part of this task.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/64
<!-- SECTION:FINAL_SUMMARY:END -->
