---
id: CANJA-392
title: 'canja-infra: deploys link to their commit'
status: To Do
assignee: []
created_date: '2026-12-26T14:56:33Z'
updated_date: '2026-12-26T18:53:09Z'
field_updated_at:
  content: '2026-12-26T18:53:09.010Z'
labels:
  - canja-infra
dependencies:
  - CANJA-382
  - CANJA-385
type: chore
ordinal: 313000
workflow_history:
  - at: '2026-12-26T14:56:34Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
New: in `environments/production/argo-cd/values.yaml`, the notification's `revisionPath` is the image's tag as it is, the commit, and `environmentURL` is that commit's page.
Goes away: the `v` before the tag, and the link to a release.
Until each app runs an image named by its commit, its deploys don't show in GitHub. Going back to an earlier commit still updates that commit's old deployment, as the README says of versions.
Checked before merging with `argocd admin notifications` on the rendered configuration, as CANJA-367 did, with an image tagged by a SHA; seen in GitHub after the landing.

Integration branch: chore/commit-hash-versions

Docs to update: canja-infra `docs/README.md` (Deploys in GitHub, and where it says version for a deployable).
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 canja-api's and canja-cellar's production deployments in GitHub are on the commit deployed and link to it
- [ ] #2 A sync that fails, or a pod that never gets ready, still shows as failed on its commit
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
