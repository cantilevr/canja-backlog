---
id: CANJA-387
title: 'canja-console: deploys are named by their commit'
status: To Do
assignee: []
created_date: '2026-12-26T14:56:32Z'
updated_date: '2026-12-26T18:53:07Z'
field_updated_at:
  content: '2026-12-26T18:53:07.943Z'
labels:
  - canja-console
dependencies:
  - CANJA-382
type: chore
ordinal: 308000
workflow_history:
  - at: '2026-12-26T14:56:32Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
New:
- `scripts/record-deployment.sh` creates the GitHub deployment on the commit's SHA and links to `https://github.com/cantilevr/canja-console/commit/<sha>`.
- The e2e tests run `ghcr.io/cantilevr/canja-api:latest`, pulled every time.

Goes away: `version.yml`, `release.yml`, `scripts/version.sh`; the wait for a release tag in `record-deployment.sh`; `e2e/api-version.sh`, `LUME_API_VERSION` (`package.json`, `e2e/compose.yaml`, `check.yml`) and loading `PACKAGES_READ_TOKEN` in `e2e:up`; `.env.local.example` and what the docs say of `.env.local`, which only `e2e:up` read; `PACKAGES_READ_TOKEN` on `check.yml`'s `pnpm e2e:up` step. `docker login ghcr.io` stays, in CI and locally. Cloudflare Pages builds each commit, so there are no rebuilds.

With the user's approval, already given, Claude removes `version`, and nothing else, from the ruleset's required checks just before this pull request merges, and compares the ruleset before and after.

Integration branch: chore/commit-hash-versions

Docs to update: canja-console `docs/conventions.md`, `docs/patterns/testing.md`, `README.md`.
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 A merge creates no version, tag or release
- [ ] #2 A production deployment in GitHub is on its commit and links to it
- [ ] #3 The e2e tests run canja-api's newest image
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
