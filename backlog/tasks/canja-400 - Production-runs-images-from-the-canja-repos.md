---
id: CANJA-400
title: Production runs images from the canja repos
status: Done
assignee: []
created_date: '2026-12-26T18:52:36Z'
updated_date: '2026-12-27T03:48:11Z'
field_updated_at:
  status: '2026-12-27T03:48:11.641Z'
  content: '2026-12-27T03:48:11.641Z'
labels:
  - canja-infra
dependencies:
  - CANJA-434
type: chore
ordinal: 321000
workflow_history:
  - at: '2026-12-26T18:52:36Z'
    status: To Do
  - at: '2026-12-27T03:31:49Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T03:44:50Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T03:48:11Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [1, 2, 3]}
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
- [x] #1 Production runs the canja-api and canja-cellar images
- [x] #2 Argo CD reads canja-infra and every application is in sync
- [x] #3 The database and the files are as before, and the plan replaces neither
- [x] #4 A deploy shows in the GitHub repo it belongs to
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
Stacked on CANJA-434, which brings the commit rule and the task status this pull request needs.

1. The charts `lume-api` and `lume-cellar` pull `ghcr.io/cantilevr/canja-api` and `canja-cellar`. The charts, applications, services, containers and namespace keep their names until CANJA-439.
2. `environments/production/lume-api/` and `lume-cellar/` become `canja-api/` and `canja-cellar/`, where the releases of CANJA-401 and CANJA-402 record their versions. `lume-db/` is no repo's and stays. `check-charts.sh`, `make-api-secrets.sh` and the applications follow.
3. Argo CD reads `canja-infra`: `apps/values.yaml` and `make-repo-secret.sh`. The user writes the encrypted credential again with that script and canja-bot's new key; the Secret in the cluster keeps its name, `lume-infra-repo`.
4. Deploys in GitHub: the template makes the repo's name from the application's, so it turns `lume-` into `canja-` until the applications are renamed.
5. The docs of each.
6. Check: the rendered charts and applications before and after differ only in the image, the paths and the address, no Kubernetes object changes name, and the Terraform plan has no change.

**Not to be landed before CANJA-401 and CANJA-402 merge:** until their first release there is no image under the new names, and the versions recorded here are the old images'.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- Argo CD matches its credential by the repo's address. The repo is public, so Argo CD can read either address while the two change, in any order.
- Until the landing has synced: canja-bot's old key stays active in GitHub, since the credential in the cluster holds it, and the repo stays public.
- Before landing, both images must exist and the cluster must be able to pull them. CANJA-401 has a criterion for it; CANJA-402 has none, so canja-cellar's is checked too. If a pull fails, the old pod keeps serving.
- Between the landing and the root application's sync, a few minutes, `lume-api` and `lume-cellar` may show an error, since their old folders are gone. Nothing is pruned.
- The plan's one change, the order of the files bucket's two lifecycle rules, is on `main` too and comes from no file here.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/59
<!-- SECTION:FINAL_SUMMARY:END -->
