---
id: CANJA-439
title: Production's configuration is for canja-server
status: In Progress
assignee: []
created_date: '2026-12-26T20:20:04Z'
updated_date: '2026-12-28T18:10:03Z'
field_updated_at:
  content: '2026-12-28T18:10:03.033Z'
  status: '2026-12-28T18:10:03.033Z'
labels:
  - canja-infra
dependencies:
  - CANJA-429
  - CANJA-430
  - CANJA-431
type: chore
ordinal: 360000
workflow_history:
  - at: '2026-12-26T20:20:04Z'
    status: To Do
  - at: '2026-12-28T18:10:03Z'
    from: To Do
    status: In Progress
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The move's second landing. **It merges only after CANJA-438 has landed and the old server is off with its Argo CD controller stopped (CANJA-432):** the old Argo CD follows the same `main`, and would start everything under the new names there too, with an empty database.

It is written, reviewed and its secrets encrypted before CANJA-438 lands, stacked on CANJA-438's branch; its plan is read again once CANJA-438 has landed.

The Kubernetes provider points to canja-server. The namespace, charts, Argo CD applications, services, the database cluster `canja-db`, the database `canja` and its roles `canja_app` and `canja_owner` take their names, and with them everything that names them: the secrets made by Terraform and by `bootstrap/`, `ghcr-pull`, Cellar's `CANJA_API_URL`, the network policy, the tunnel's service addresses, and the alert queries that filter on the namespace or a container. A rule with no data counts as fine, so a missed one is never noticed.

The database backs up to a new bucket, `canja-db-backups`. The API and Cellar stay at 0 replicas, so the API can't fill the new database before the data is copied. The encrypted secrets hold the namespace, so the user encrypts them again.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md` (Secrets, The database, Backups, configuration, The tunnel, Alerts); doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The rendered charts, bootstrap scripts and alert queries name no lume namespace, service, container, database or role
- [ ] #2 The plan replaces nothing that holds data, and leaves the old server and buckets as they are
- [ ] #3 The API and Cellar have 0 replicas
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Point the Kubernetes provider at `canja-server`, with that cluster's own certificates.
- Name the namespace, charts, applications, services, the database cluster, database and roles canja, and with them everything that names them: Terraform's and `bootstrap/`'s Secrets, `CANJA_API_URL`, the network policy, the tunnel's service addresses, the monitoring cluster's name, the uptime checks and the alert queries.
- Add the bucket `canja-db-backups` with a token of its own. `lume-db-backups` and its token stay.
- Drop what mapped `lume-` names to repo names, in Argo CD's notifications and `scripts/check-charts.sh`.
- The API and Cellar stay at 0 replicas, from CANJA-438.
- The user encrypts the hand-made Secrets again, under their new names and namespace (below).
- Update `docs/README.md`.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- **The way back.** A Kubernetes resource whose name in the cluster is the same on both servers (`monitoring`, `cloudflared`, `cloudflared-token`, `grafana-cloud`) keeps its address in Terraform. Undoing this then brings back CANJA-438's `removed` blocks for them, which forget them. Under a new address, Terraform would delete the old server's copies. The other addresses either stay too, or name objects that the old server doesn't have.
- The database users' passwords are the ones production has now: only the roles' names change.
- The uptime checks are renamed here, not in CANJA-440, because the "unreachable" alerts' queries name them.
- Account labels that still say lume (the tunnel, Access, Grafana's contact points, rulesets) are CANJA-440's.
- `canja-cellar`'s `docs/conventions.md` names `charts/lume-cellar`, and will need `charts/canja-cellar`.

### Encrypting the Secrets again

The user runs this on this branch, with their copy of the age key. It changes only the names and namespaces, and prints no value. Tried on made-up Secrets with a throwaway key.

```sh
export SOPS_AGE_KEY_FILE=<age key file>
(set -euo pipefail
for f in environments/production/canja-api/secrets.sops.yaml environments/production/argo-cd/secrets.sops.yaml; do
  sops -d "$f" \
    | yq '.metadata.name |= sub("^lume-", "canja-") | .metadata.namespace |= sub("^lume$", "canja")' \
    | sops --encrypt --filename-override "$f" --input-type yaml --output-type yaml /dev/stdin > "$f.new"
  mv "$f.new" "$f"
done)
for f in environments/production/{canja-api,argo-cd}/secrets.sops.yaml; do sops -d "$f" | yq -N '.metadata | [.namespace, .name] | join("/")'; done
```

The last line shows `canja/canja-api-sops`, `canja/ghcr-pull` and `argocd/canja-infra-repo`.
<!-- SECTION:NOTES:END -->
