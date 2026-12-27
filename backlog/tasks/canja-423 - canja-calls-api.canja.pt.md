---
id: CANJA-423
title: canja calls api.canja.pt
status: To Do
assignee: []
created_date: '2026-12-26T18:52:43Z'
updated_date: '2026-12-26T20:20:12Z'
field_updated_at:
  content: '2026-12-26T20:20:12.589Z'
labels:
  - canja-cli
dependencies:
  - CANJA-416
  - CANJA-422
type: chore
ordinal: 344000
workflow_history:
  - at: '2026-12-26T18:52:43Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The command's default address, used when `CANJA_API_URL` isn't set.

Starts once chore/canja-code has landed.

Integration branch: chore/canja-domain

Docs to update: canja-cli's README; doc-10.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 With no address set, canja calls https://api.canja.pt
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
