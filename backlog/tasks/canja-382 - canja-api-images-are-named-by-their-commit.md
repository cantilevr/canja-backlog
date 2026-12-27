---
id: CANJA-382
title: 'canja-api: images are named by their commit'
status: Done
assignee: []
created_date: '2026-12-26T14:56:30Z'
updated_date: '2026-12-27T16:09:38Z'
field_updated_at:
  status: '2026-12-27T16:09:38.529Z'
  content: '2026-12-27T16:09:38.529Z'
labels:
  - canja-api
dependencies:
  - CANJA-381
type: chore
ordinal: 303000
workflow_history:
  - at: '2026-12-26T14:56:30Z'
    status: To Do
  - at: '2026-12-27T15:53:26Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T16:07:54Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T16:09:38Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
New:
- A merge publishes the image tagged with the commit's full SHA, points `latest` at it, and records the SHA in canja-infra's branch of the same name, made from its `main` if missing, as today. The SHA is written quoted, so YAML never reads it as a number. Whatever was recorded, a number included, is replaced.
- The build pushes only the SHA tag. Then, if the commit is still the head of its integration branch, `latest` is pointed at that image (`docker buildx imagetools create`), and the SHA is recorded, with the same check just before. Otherwise the run says so and succeeds, changing neither.
- An image already published under the commit is not built again; the run goes on with its other steps. So a rebuild or re-run is always safe, and needs no "already released" refusal.

Goes away: `version.yml`, `scripts/version.sh`, `.github/actions/version`, `.github/actions/oasdiff` and its rule in `renovate.json`; the `major` input; GitHub releases and their files; the `org.opencontainers.image.version` label. The `breaking-change` label is deleted in CANJA-394.

Until this branch lands, rebuild with `gh workflow run release.yml --ref chore/commit-hash-versions -f branch=chore/commit-hash-versions`.
With the user's approval, already given, Claude removes `version`, and nothing else, from the ruleset's required checks just before this pull request merges, and compares the ruleset before and after.

Integration branch: chore/commit-hash-versions

Docs to update: canja-api `docs/patterns/testing.md` (CI), `docs/patterns/requests.md` ("A change only adds; review keeps it, not CI"), `docs/conventions.md`.
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A merge publishes the image under its commit and `latest`, and records the commit in canja-infra
- [x] #2 Re-running an older release, also after a rebase, changes neither the recorded commit nor `latest`
- [x] #3 A pull request that changes the contract needs no label
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `release.yml`: a merge into an integration branch, or a run by hand with only the branch, builds the image and pushes it under the commit's full SHA only. An image already there under the commit isn't built again. Only a "not found" answer counts as missing.
- Then, only if the commit is still its integration branch's head, `latest` is pointed at that image (`docker buildx imagetools create`), and the SHA is recorded, quoted, in canja-infra's branch of the same name. Each is checked just before, by one script that the clients' job uses too. Otherwise the run says so and succeeds.
- `version.yml`, `scripts/version.sh`, `.github/actions/version`, `.github/actions/oasdiff` and its Renovate rule, the `major` input, GitHub releases and the image's version label go away.
- A merge into another task's branch no longer releases anything, as in canja-tokens.
- `docs/patterns/testing.md`, `docs/patterns/requests.md` and `docs/conventions.md` follow.
- Just before the merge, `version` comes out of the ruleset's required checks.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- `scripts/still-head.sh` replaces the check CANJA-381 wrote inside the clients' job, so `latest`, the clients and the record are checked alike, each just before it changes something.
- `record-version.sh` keeps its name, as canja-cellar's will (CANJA-385). Its commits name the short SHA, since the full one would nearly fill the 72 characters; the file holds the full one, quoted.
- The commit this branch starts from already has its image under its SHA: today's releases push that tag too.
- `docs/patterns/testing.md` has a new "Releasing" section, in place of the rebuild's paragraph under "The contract".
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-api/pull/160
<!-- SECTION:FINAL_SUMMARY:END -->
