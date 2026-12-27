---
id: CANJA-424
title: Console says Canja and shows the new addresses
status: To Do
assignee: []
created_date: '2026-12-26T18:52:43Z'
updated_date: '2026-12-26T20:20:13Z'
field_updated_at:
  content: '2026-12-26T20:20:13.652Z'
labels:
  - canja-console
dependencies:
  - CANJA-417
type: chore
ordinal: 345000
workflow_history:
  - at: '2026-12-26T18:52:43Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The name in page titles, the bar, texts and messages in both languages; the start of a shared link's address, now `garrafeira.canja.pt/`; and the links to the legal texts, now on `canja.pt`. No design: the look, the colours and the Portuguese form of address stay as they are. Canja is feminine in Portuguese ("na Canja", doc-47).

Starts once chore/canja-code has landed.

Integration branch: chore/canja-domain

Docs to update: canja-console's page docs, where they show the texts; doc-8.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No page, title or message says lume, in either language
- [ ] #2 The shared link Console shows and copies starts with https://garrafeira.canja.pt/
- [ ] #3 The links to the legal texts go to canja.pt
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
