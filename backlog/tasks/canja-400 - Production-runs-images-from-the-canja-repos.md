---
id: CANJA-400
title: Production runs images from the canja repos
status: To Do
assignee: []
created_date: '2026-12-26T18:52:36Z'
updated_date: '2026-12-26T20:20:06Z'
field_updated_at:
  content: '2026-12-26T20:20:06.587Z'
labels:
  - canja-infra
dependencies:
  - CANJA-434
type: chore
ordinal: 321000
workflow_history:
  - at: '2026-12-26T18:52:36Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
An image is named after its repo, so the first release of CANJA-401 and CANJA-402 publishes `ghcr.io/cantilevr/canja-api` and `canja-cellar`. The charts pull those, the folders under `environments/production/` take the repos' names, since releases and landing look for them there, and Argo CD reads `canja-infra`.

Everything inside the cluster keeps its name until the move to canja-server (CANJA-439): applications, charts, services, containers, namespace and database. Renaming an application here would leave the old one's pods running beside the new, on the same database, and would silence two alerts that look for a container by name.

Argo CD's encrypted secret holds the repo's address and the bot's key: the user makes it again with `bootstrap/make-repo-secret.sh`.

Its criteria are seen in production after the landing. Before the merge, the Terraform plan and the rendered charts are read for them.

Integration branch: chore/canja-names

Docs to update: canja-infra `README.md`, `docs/README.md`, `docs/conventions.md`; doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Production runs the canja-api and canja-cellar images
- [ ] #2 Argo CD reads canja-infra and every application is in sync
- [ ] #3 The database and the files are as before, and the plan replaces neither
- [ ] #4 A deploy shows in the GitHub repo it belongs to
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
