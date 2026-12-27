---
id: CANJA-414
title: Production uses the API's new settings and metrics
status: In Progress
assignee: []
created_date: '2026-12-26T18:52:40Z'
updated_date: '2026-12-27T23:20:09Z'
field_updated_at:
  content: '2026-12-27T23:20:09.812Z'
  status: '2026-12-27T23:20:09.812Z'
labels:
  - canja-infra
dependencies:
  - CANJA-412
type: chore
ordinal: 335000
workflow_history:
  - at: '2026-12-26T18:52:40Z'
    status: To Do
  - at: '2026-12-27T23:20:09Z'
    from: To Do
    status: In Progress
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The other side of CANJA-412: the settings in `environments/production/canja-api/values.yaml`; Cellar's `LUME_API_URL`, now `CANJA_API_URL`, in `environments/production/canja-cellar/values.yaml`; the secrets' names in the encrypted files and the scripts that make them, which only the user can encrypt again, with their values unchanged; and the alert rules, whose queries name the metrics (`lume_event_stuck`, `lume_job_*`). A query for a metric that no longer exists doesn't fail, it goes quiet, so each alert is checked against data. The Sentry projects are renamed too, in place: a replaced project loses its issues.

It lands together with CANJA-412 and CANJA-418.

Its criteria are seen in production after the landing. Before the merge, the Terraform plan and the rendered charts are read for them.

Integration branch: chore/canja-code

Docs to update: canja-infra `docs/README.md` (lume-api's configuration, Alerts, Sentry).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The API starts with the new settings, sends email and stores files, and Cellar reads its catalogues from it
- [ ] #2 Every metric and label an alert's query reads has data after the deploy, apart from failed job runs, which exist only once a job has failed
- [ ] #3 The Sentry projects are canja-*, with their earlier issues and alerts
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- The API's settings in `environments/production/canja-api/values.yaml` go from `lume.*` to `canja.*`, with the same values. The chart makes the environment variables from them, so it doesn't change.
- `LUME_FILES_*` become `CANJA_FILES_*` in the Secret Terraform writes. Cellar's `LUME_API_URL` becomes `CANJA_API_URL`.
- `bootstrap/make-api-secrets.sh` writes `CANJA_EMAIL_RESENDAPIKEY` and `CANJA_ADMIN_APIKEYHASH`, and reads `CANJA_API_KEY`, the name the command takes in CANJA-416.
- `secrets.sops.yaml` needs the age key, so the user renames its two variables, with their values unchanged, in a commit on this branch.
- The alert rules read `canja_event_stuck`, `canja_job_run_seconds_count`, `canja_job_last_success_seconds` and `canja_job_interval_seconds`, the names the API's code gives them.
- The Sentry projects, and their keys' names, become `canja-*`. The plan must show them updated in place, never replaced.
- `docs/README.md` follows.
- Left alone: the namespace, charts, services, Secrets' names, database and container names (CANJA-439), addresses and the sender (chore/canja-domain), and the files bucket (CANJA-430).
<!-- SECTION:PLAN:END -->
