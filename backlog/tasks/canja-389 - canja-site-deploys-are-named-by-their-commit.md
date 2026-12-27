---
id: CANJA-389
title: 'canja-site: deploys are named by their commit'
status: Done
assignee: []
created_date: '2026-12-26T14:56:32Z'
updated_date: '2026-12-27T21:35:10Z'
field_updated_at:
  status: '2026-12-27T21:35:10.409Z'
  content: '2026-12-27T21:35:10.409Z'
labels:
  - canja-site
dependencies:
  - CANJA-410
type: chore
ordinal: 310000
workflow_history:
  - at: '2026-12-26T14:56:32Z'
    status: To Do
  - at: '2026-12-27T21:31:49Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T21:34:31Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T21:35:10Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
New: `scripts/record-deployment.sh` creates the GitHub deployment on the commit's SHA and links to `https://github.com/cantilevr/canja-site/commit/<sha>`.
Goes away: `version.yml`, `release.yml`, `scripts/version.sh`, `scripts/rebuild-target.sh`; the wait for a release tag.
With the user's approval, already given, Claude removes `version`, and nothing else, from the ruleset's required checks just before this pull request merges, and compares the ruleset before and after.

Integration branch: chore/commit-hash-versions

Docs to update: canja-site `docs/conventions.md`, `docs/patterns/layout.md`.
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A merge creates no version, tag or release
- [x] #2 A production deployment in GitHub is on its commit and links to it
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `scripts/record-deployment.sh` creates the GitHub deployment on the pushed commit's SHA at once and links to that commit, with no wait for a release tag, as canja-console's does since CANJA-387.
- `version.yml`, `release.yml`, `scripts/version.sh` and `scripts/rebuild-target.sh` go away.
- `docs/conventions.md`, `docs/patterns/layout.md` and `docs/README.md` follow.
- `version` leaves the ruleset's required checks just before this merges.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- `scripts/record-deployment.sh` is the same file as canja-console's. How it reads Cloudflare's checks is unchanged.
- `docs/conventions.md` no longer says the packages token goes in `.env.local`, listed by `.env.local.example`: this repo never had that file, and pnpm reads the token from `~/.npmrc`, as the README says.
- `docs/patterns/layout.md` now lists `record-deployment.sh`, the one script left.
- The ruleset still requires `version`, which nothing reports any more; it is removed just before this merges.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-site/pull/24
<!-- SECTION:FINAL_SUMMARY:END -->
