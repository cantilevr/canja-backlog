---
id: CANJA-381
title: 'canja-api: each client counts its own versions'
status: To Do
assignee: []
created_date: '2026-12-26T14:56:30Z'
updated_date: '2026-12-26T20:20:09Z'
field_updated_at:
  content: '2026-12-26T20:20:09.893Z'
labels:
  - canja-api
dependencies:
  - CANJA-410
type: chore
ordinal: 302000
workflow_history:
  - at: '2026-12-26T14:56:30Z'
    status: To Do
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
- [ ] #1 A merge that changes one client's spec or code publishes that client at its own next 0.0.x, and not the other
- [ ] #2 A merge that changes neither publishes no client
- [ ] #3 Installing a client without naming a version gets its newest 0.0.x
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
