---
id: CANJA-385
title: 'canja-cellar: images are named by their commit'
status: Done
assignee: []
created_date: '2026-12-26T14:56:31Z'
updated_date: '2026-12-27T16:56:46Z'
field_updated_at:
  status: '2026-12-27T16:56:46.354Z'
  content: '2026-12-27T16:56:46.354Z'
labels:
  - canja-cellar
dependencies:
  - CANJA-382
type: chore
ordinal: 306000
workflow_history:
  - at: '2026-12-26T14:56:31Z'
    status: To Do
  - at: '2026-12-27T16:47:12Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T16:56:06Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T16:56:46Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
New:
- A merge publishes the image tagged with the commit's full SHA and records it, quoted, in canja-infra's branch of the same name, made from its `main` if missing. It records only when the commit is still the head of its integration branch, and replaces whatever was there. An image already published under the commit is not built again.
- Sentry's release is the bare SHA, as canja-api's and Console's.
- The e2e tests run `ghcr.io/cantilevr/canja-api:latest`, pulled every time.

Goes away: `version.yml`, `scripts/version.sh`; the tag check and "(patch)" in `scripts/rebuild-target.sh`; the number comparison in `scripts/record-version.sh`; GitHub releases; the image's version label; the Dockerfile's `VERSION` and the README's `--build-arg`, replaced by the commit; `e2e/api-version.sh`, `LUME_API_VERSION` (`package.json`, `e2e/compose.yaml`, `check.yml`) and loading `PACKAGES_READ_TOKEN` in `e2e:up`; `.env.local.example` and what the docs say of `.env.local`, which only `e2e:up` read; `PACKAGES_READ_TOKEN` on `check.yml`'s `pnpm e2e:up` step. `docker login ghcr.io` stays, in CI and locally. The README's local `docker build` still needs `PACKAGES_READ_TOKEN`, exported.

Until this branch lands, rebuild with `gh workflow run release.yml --ref chore/commit-hash-versions -f branch=chore/commit-hash-versions`.
With the user's approval, already given, Claude removes `version`, and nothing else, from the ruleset's required checks just before this pull request merges, and compares the ruleset before and after.

Integration branch: chore/commit-hash-versions

Docs to update: canja-cellar `docs/conventions.md` (written out, no longer "as Console's"), `docs/patterns/testing.md`, `README.md`.
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A merge publishes the image under its commit and records it in canja-infra
- [x] #2 Re-running an older release, also after a rebase, doesn't change the recorded commit
- [x] #3 An error in Sentry shows the commit it happened on
- [x] #4 The e2e tests run canja-api's newest image
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `release.yml` follows canja-api's (CANJA-382), without `latest` or clients: the image is pushed under the commit's full SHA, unless it is already there, and recorded, quoted, in canja-infra's branch of the same name, only while the commit is still the head of its integration branch (`scripts/still-head.sh`, the same as canja-api's).
- `scripts/rebuild-target.sh` only checks the branch and prints its head; `scripts/record-version.sh` no longer compares numbers.
- `version.yml`, `scripts/version.sh`, GitHub releases and the version label go.
- Sentry's release is the bare SHA, from the `Dockerfile`'s `REVISION`.
- The end-to-end tests run `ghcr.io/cantilevr/canja-api:latest`, pulled every time; `e2e/api-version.sh`, `LUME_API_VERSION` and `.env.local.example` go.
- `docs/conventions.md`, `docs/patterns/testing.md` and the README match.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The workflow's own token only reads the repo now (`contents: read`), since a release no longer writes a tag or a GitHub release.
- `queue: max` keeps every waiting release, as in the other repos: without it, a newer waiting run cancels an older one. actionlint rejects it, though GitHub documents it; CI doesn't run actionlint.
- `.env.local` stays ignored by git. A copy on someone's machine is no longer needed, though Next.js still loads it; it can be deleted.
- The tests' Sentry release is a plain value, since the app only passes on what it is given.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-cellar/pull/53
<!-- SECTION:FINAL_SUMMARY:END -->
