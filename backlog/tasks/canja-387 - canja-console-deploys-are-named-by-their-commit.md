---
id: CANJA-387
title: 'canja-console: deploys are named by their commit'
status: Done
assignee: []
created_date: '2026-12-26T14:56:32Z'
updated_date: '2026-12-27T17:20:08Z'
field_updated_at:
  status: '2026-12-27T17:20:08.683Z'
  content: '2026-12-27T17:20:08.683Z'
labels:
  - canja-console
dependencies:
  - CANJA-382
type: chore
ordinal: 308000
workflow_history:
  - at: '2026-12-26T14:56:32Z'
    status: To Do
  - at: '2026-12-27T17:10:41Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T17:16:14Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T17:20:08Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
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
- [x] #1 A merge creates no version, tag or release
- [x] #2 A production deployment in GitHub is on its commit and links to it
- [x] #3 The e2e tests run canja-api's newest image
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `version.yml`, `release.yml` and `scripts/version.sh` go: Cloudflare Pages builds each commit, so a merge creates no version, tag or release, and there are no rebuilds.
- `scripts/record-deployment.sh` creates the GitHub deployment on the commit's SHA at once, with no wait for a tag, and links to the commit.
- The end-to-end tests run `ghcr.io/cantilevr/canja-api:latest`, pulled every time; `e2e/api-version.sh`, `LUME_API_VERSION` and `.env.local.example` go.
- `docs/conventions.md`, `docs/patterns/testing.md` and the README match.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- A deployment now appears as soon as `main` moves: before, it waited up to five minutes for the release's tag, and a commit without one got no deployment.
- How it reads Cloudflare's build, leaving out the branch previews' checks, is unchanged.
- `.env.local` stays ignored by git. A copy on someone's machine is no longer needed, though Vite still loads it; it can be deleted.
- Sentry's release was already the commit.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-console/pull/96
<!-- SECTION:FINAL_SUMMARY:END -->
