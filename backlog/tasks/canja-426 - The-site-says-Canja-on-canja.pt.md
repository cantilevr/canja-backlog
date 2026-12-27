---
id: CANJA-426
title: The site says Canja, on canja.pt
status: To Do
assignee: []
created_date: '2026-12-26T18:52:44Z'
labels:
  - canja-site
dependencies:
  - CANJA-393
type: chore
ordinal: 347000
workflow_history:
  - at: '2026-12-26T18:52:44Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Starts once chore/commit-hash-versions has landed. The home page, header, titles, not-found page, canonical and language addresses, sitemap and `robots.txt`. The legal texts are CANJA-427's. No design: the look, the colours and the Portuguese form of address stay as they are. Canja is feminine in Portuguese ("na Canja", doc-47).

Integration branch: chore/canja-domain

Docs to update: canja-site's docs, where they show the texts.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The home page, header, titles and not-found page say Canja, in both languages
- [ ] #2 Canonical addresses, the sitemap and robots.txt use canja.pt
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
