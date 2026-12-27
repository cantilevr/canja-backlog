---
id: CANJA-392
title: 'canja-infra: deploys link to their commit'
status: Done
assignee: []
created_date: '2026-12-26T14:56:33Z'
updated_date: '2026-12-27T22:00:47Z'
field_updated_at:
  status: '2026-12-27T22:00:47.513Z'
  content: '2026-12-27T22:00:47.513Z'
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
  - at: '2026-12-27T21:55:19Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T21:59:52Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T22:00:47Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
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
- [x] #1 canja-api's and canja-cellar's production deployments in GitHub are on the commit deployed and link to it
- [x] #2 A sync that fails, or a pod that never gets ready, still shows as failed on its commit
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `environments/production/argo-cd/values.yaml`: the notification's `revisionPath` is the image's tag as it is, the commit, and `environmentURL` is that commit's page, in place of `v<version>` and its release.
- `docs/README.md` and `README.md` say commit or image where they said version for a deployable.
- Checked with Argo CD 3.6.3's own `argocd admin notifications` on the rendered configuration, with images tagged by a SHA, against a stand-in for GitHub's API.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- Argo CD finds the deployment to update by its `ref`, exactly as created, and the environment. GitHub finds one by a full SHA as it does by a tag: seen on three public repos.
- This has to reach `main` with the image tags already on this branch: with the old template, a SHA would become the tag `v<sha>`, which GitHub refuses.
- At the landing, the apps can sync before the controller has the new template. In progress is sent once per sync, so it can be missing for that first deploy; an outcome GitHub refuses is sent again at the application's next update.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/65
<!-- SECTION:FINAL_SUMMARY:END -->
