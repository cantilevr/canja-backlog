---
id: LUME-425
title: Catalogues say Made with Canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:43Z'
labels:
  - lume-cellar
dependencies:
  - LUME-418
type: chore
ordinal: 346000
workflow_history:
  - at: '2026-12-26T18:52:44Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The footer ("Feito com Canja", "Made with Canja"), the WhatsApp contact message, page titles, the links to the site, and the address photos are allowed to come from, now `files.canja.pt`. No design: the look, the colours and the Portuguese form of address stay as they are. Canja is feminine in Portuguese ("na Canja", doc-47).

Integration branch: chore/canja-domain

Docs to update: canja-cellar's page docs, where they show the texts; doc-4.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No page or message says lume, in either language
- [ ] #2 Photos and logos load from files.canja.pt
- [ ] #3 The footer's links open canja.pt, and a shared link's preview shows the new address
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
