---
id: CANJA-430
title: Production's files are served from canja-files
status: To Do
assignee: []
created_date: '2026-12-26T18:52:45Z'
updated_date: '2026-12-26T20:27:38Z'
field_updated_at:
  content: '2026-12-26T20:27:38.994Z'
labels:
  - canja-infra
dependencies:
  - CANJA-443
type: chore
ordinal: 351000
workflow_history:
  - at: '2026-12-26T18:52:45Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
`files.canja.pt` and the API switch from `lume-files` to `canja-files`, whose copy CANJA-443 made. Photos fail to load while the domain moves. The API reads its keys only when it starts, and may start before Terraform has written the new ones, so once the apply has succeeded the user restarts its pod. What was uploaded since the first copy is then copied too. `lume-files` stays until CANJA-433.

Starts once the files are copied (CANJA-443). Its criteria are seen in production after the landing. Before the merge, the Terraform plan is read for them.

Integration branch: chore/canja-infrastructure

Docs to update: canja-infra `docs/README.md` (Files).
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Every photo and logo loads, and a new upload works
- [ ] #2 No object in lume-files is missing from canja-files
- [ ] #3 The plan destroys no bucket
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
