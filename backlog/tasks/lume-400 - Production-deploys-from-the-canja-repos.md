---
id: LUME-400
title: Production deploys from the canja repos
status: To Do
assignee: []
created_date: '2026-12-26T18:52:36Z'
labels:
  - lume-infra
dependencies:
  - LUME-397
  - LUME-399
type: chore
ordinal: 321000
workflow_history:
  - at: '2026-12-26T18:52:36Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The charts, Argo CD applications, environment folders and repo addresses take the new names. An image is named after its repo, so the first release of LUME-401 and LUME-402 publishes `ghcr.io/cantilevr/canja-api` and `canja-cellar`; the charts point there, with the recorded versions coming from those releases.

A Pages project's `pages.dev` address can't be changed, so Console and the site get new projects, `canja-console` and `canja-site`, which take over today's domains. The old ones are deleted once the new ones serve them.

The database, buckets, namespace and server keep their names here (chore/canja-infrastructure renames them). Nothing that holds data may be replaced: the Terraform plan and Argo CD's diff are read for that before landing.

It also does for this repo what the other repos' tasks do: workflows, commit rule, README and docs.

Integration branch: chore/canja-names

Docs to update: canja-infra `README.md`, `docs/README.md`, `docs/conventions.md`; doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 After landing, production runs the canja-api and canja-cellar images
- [ ] #2 Console and the site are served by the new Pages projects on today's addresses, and a push to either repo builds
- [ ] #3 The database and the files are the same as before, and neither is replaced in the plan
- [ ] #4 A deploy shows in the GitHub repo it belongs to
- [ ] #5 A CANJA- pull request passes and moves its task, and a LUME- title is refused
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
