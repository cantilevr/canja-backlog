---
id: CANJA-421
title: Emails say Canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:42Z'
updated_date: '2026-12-26T20:20:13Z'
field_updated_at:
  content: '2026-12-26T20:20:13.298Z'
labels:
  - canja-api
dependencies:
  - CANJA-412
type: chore
ordinal: 342000
workflow_history:
  - at: '2026-12-26T18:52:42Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The invitation and sign-in emails say Canja where they say lume, in both languages: subject, text, button and footer. No design: the look, the colours and the Portuguese form of address stay as they are. Canja is feminine in Portuguese ("na Canja", doc-47).

Starts once chore/canja-code has landed.

Integration branch: chore/canja-domain

Docs to update: canja-api `docs/modules/notification/emails.md`.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 Neither email says lume, in either language, and the Portuguese agrees with a feminine name
- [ ] #2 The Portuguese and English emails, built and read in a local inbox, link to the address the API is set to
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
