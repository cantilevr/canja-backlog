---
id: CANJA-394
title: Remove the old versions
status: Done
assignee: []
created_date: '2026-12-26T14:56:34Z'
updated_date: '2026-12-28T20:48:48Z'
field_updated_at:
  status: '2026-12-28T20:48:48.032Z'
  content: '2026-12-28T20:48:48.033Z'
labels:
  - canja-backlog
dependencies:
  - CANJA-393
type: chore
ordinal: 315000
workflow_history:
  - at: '2026-12-26T14:56:34Z'
    status: To Do
  - at: '2026-12-28T20:42:58Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T20:48:48Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Starts once `chore/commit-hash-versions` has landed and a later landing has put a second commit-named build of both canja-api and canja-cellar in production, so there is one to go back to; the landing of chore/canja-code provides it. It has no pull request: its status is moved by hand.

First list everything below as it is that day, and delete only what the user approves from that list.
- Every GitHub release, and every `v*` tag except `v0.0.*`, in the six code repos (317 of each on 2026-12-26).
- The four old npm packages, whole: lume-tokens, lume-cli, lume-api-client and lume-api-admin-client. No repo's `main` installs one any more.
- The old lume-api and lume-cellar images, whole, and every canja-api and canja-cellar image with an x.y.z tag, its SHA tag with it. Then an untagged one only if no kept image's manifest list names it. Never one tagged only with a commit, or with a commit and `latest`, nor one that canja-infra's `main` records, now or in the commit before, whatever its tags.
- The labels major, minor, patch, no-release and breaking-change.

Needs a login with `read:packages` and `delete:packages`. Releases and tags can't be restored; packages and images can, for 30 days. Links to old releases stop working, and commits from before the switch no longer install, so going back is by image, never by rebuilding old code. A public package's version with over 5,000 downloads needs GitHub Support.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 No release, tag, package, image or label from the old convention is left, nor any lume-* package or image
- [x] #2 Every repo's main installs and builds from a clean checkout
- [x] #3 Every image kept still pulls for arm64
- [x] #4 Production runs throughout
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Deleted on 2026-12-28, from the list the user approved: 324 releases and their 324 `v*` tags; the packages lume-tokens, lume-cli, lume-api-client and lume-api-admin-client; the images lume-api and lume-cellar; canja-api 7.0.1 and 7.0.2 and canja-cellar 0.1.45, with the untagged parts only they used; the five old labels.

Kept: 10 canja-api and 6 canja-cellar images, each named by its commit. The oldest are canja-api f685e17 and canja-cellar 9d629e5, so production can go back no further than those. GitHub can restore the packages and images until 2027-01-27.

Checked afterwards: every layer of the 16 kept arm64 images downloads with the right digest; every repo with something to install or build does so from a fresh clone of main, with an empty pnpm store (canja-infra: its charts render and its Terraform validates); the production pods did not restart and logged no errors.

Docs to update: none.
<!-- SECTION:NOTES:END -->
