---
id: CANJA-416
title: The command is canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:41Z'
labels:
  - canja-cli
dependencies:
  - CANJA-413
type: chore
ordinal: 337000
workflow_history:
  - at: '2026-12-26T18:52:41Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The command `lume` becomes `canja`, `LUME_API_KEY` and `LUME_API_URL` become `CANJA_API_KEY` and `CANJA_API_URL`, and the code's own names (`LumeCommand`, the lint rules) follow. It takes the admin client of CANJA-413. The default address stays `api.lumeserve.com` until CANJA-423.

Integration branch: chore/canja-code

Docs to update: canja-cli's README and docs; doc-10, whose title is the old name.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 canja runs every command that lume ran, and its help names no lume command
- [ ] #2 It reads CANJA_API_KEY and CANJA_API_URL
- [ ] #3 No lume is left in the repo's code, apart from the default address
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
