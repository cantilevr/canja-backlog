---
id: CANJA-381
title: 'canja-api: each client counts its own versions'
status: Done
assignee: []
created_date: '2026-12-26T14:56:30Z'
updated_date: '2026-12-27T15:45:29Z'
field_updated_at:
  status: '2026-12-27T15:45:29.580Z'
  content: '2026-12-27T15:45:29.580Z'
labels:
  - canja-api
dependencies:
  - CANJA-410
type: chore
ordinal: 302000
workflow_history:
  - at: '2026-12-26T14:56:30Z'
    status: To Do
  - at: '2026-12-27T15:35:03Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T15:42:15Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T15:45:29Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Today the clients take canja-api's version, which goes away in CANJA-382.

New:
- The new package's `repository.url` names the canja repo, which GitHub uses to link the two; the package may start private, so its access is set to match the old one's.
- The packages are `@cantilevr/canja-api-client` and `@cantilevr/canja-api-admin-client`, in place of the `lume-*` ones, so their numbers start at 0.0.1. What they export keeps its names until CANJA-413.
- Each client has its own number, one more than its highest on GitHub Packages (0.0.1 first), and its own tag, `api-client-v<version>` or `admin-client-v<version>`.
- A client is published when it has no tag of its own yet, or when `git diff` from its newest tag shows a change in its spec file (`openapi.json`, `openapi-admin.json`) or its code (the paths `scripts/clients.sh` lists today).
- Publish, then tag through GitHub's API, only when the commit is still the head of its integration branch. The check is made once, just before publishing; a version that was published is always tagged. When two merges come close together, the first may publish nothing: the second's version holds both.

Goes away: oasdiff, `x-held-outside-accounts` and the release's spec files in `scripts/clients.sh`; the `version` input of `.github/actions/clients`; what `version.yml`'s comment says about clients.

From the first merge of any task on `chore/commit-hash-versions` until that branch lands, no other integration branch releases in any repo. CANJA-378 and CANJA-379 start later, after chore/canja-domain.

Integration branch: chore/commit-hash-versions

Docs to update: canja-api `docs/modules/platform/web/openapi.md`, Publishing.
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A merge that changes one client's spec or code publishes that client at its own next 0.0.x, and not the other
- [x] #2 A merge that changes neither publishes no client
- [x] #3 Installing a client without naming a version gets its newest 0.0.x
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- The packages become `@cantilevr/canja-api-client` and `@cantilevr/canja-api-admin-client`, with `repository.url` naming the canja repo. What they export, and the mutator's name, which is never published, stay until CANJA-413.
- `scripts/clients.sh` picks the clients from git alone: one with no tag of its own yet, or whose spec file or code differs from its newest tag (`api-client-v*`, `admin-client-v*`). oasdiff, the release's spec files and `x-held-outside-accounts` leave it.
- `scripts/publish-client.sh` publishes one client at its next number, one more than its highest on GitHub Packages, 0.0.1 first, then tags the commit through GitHub's API.
- `release.yml`'s `clients` job builds, checks once that the commit is still its integration branch's head, and then runs that script for each client. The runs wait in a queue, as in canja-tokens, so none is cancelled by another.
- `version.yml` no longer mentions clients. `.github/actions/clients` goes away whole: without oasdiff and the version it would only run one script, in one place.
- `docs/modules/platform/web/openapi.md` (Publishing) and the other mentions of the packages follow. canja-api's own version is CANJA-382's.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The first merge publishes both clients at 0.0.1, since neither has a tag yet.
- A client's code is compared with its tag's by content, not by history, so a rebase that changes nothing publishes nothing.
- Until CANJA-382, a merge still releases canja-api's own version and image as before, even from a commit that is no longer the branch's head; only the clients check that.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-api/pull/159
<!-- SECTION:FINAL_SUMMARY:END -->
