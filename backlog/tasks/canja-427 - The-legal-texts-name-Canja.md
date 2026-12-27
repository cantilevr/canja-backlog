---
id: CANJA-427
title: The legal texts name Canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:44Z'
updated_date: '2026-12-26T20:20:13Z'
field_updated_at:
  content: '2026-12-26T20:20:13.121Z'
labels:
  - canja-site
dependencies:
  - CANJA-426
  - CANJA-412
  - CANJA-417
  - CANJA-418
type: chore
ordinal: 348000
workflow_history:
  - at: '2026-12-26T18:52:44Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The terms, the privacy policy, the data processing agreement and the list of services: the platform's name, its addresses, `privacidade@canja.pt`, the agents' address, and the names of cookies and stored items, which CANJA-412, CANJA-417 and CANJA-418 changed. What they promise doesn't change. Their date does.

Starts once chore/canja-code has landed.

Integration branch: chore/canja-domain

Docs to update: doc-20.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No legal text says lume or lumeserve.com, in either language
- [ ] #2 Every cookie and stored item they list exists under that name in the apps, and none is missing
- [ ] #3 The user approved the texts in both languages
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
