---
id: CANJA-425
title: Catalogues say Made with Canja
status: Done
assignee: []
created_date: '2026-12-26T18:52:43Z'
updated_date: '2026-12-28T13:29:53Z'
field_updated_at:
  status: '2026-12-28T13:29:53.309Z'
  content: '2026-12-28T13:29:53.309Z'
labels:
  - canja-cellar
dependencies:
  - CANJA-418
type: chore
ordinal: 346000
workflow_history:
  - at: '2026-12-26T18:52:44Z'
    status: To Do
  - at: '2026-12-28T12:51:40Z'
    from: To Do
    status: In Progress
  - at: '2026-12-28T12:57:10Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T13:29:53Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The footer ("Feito com Canja", "Made with Canja"), the WhatsApp contact message, page titles, the links to the site, and the address photos are allowed to come from, now `files.canja.pt`. No design: the look, the colours and the Portuguese form of address stay as they are. Canja is feminine in Portuguese ("na Canja", doc-47).

Starts once chore/canja-code has landed.

Integration branch: chore/canja-domain

Docs to update: canja-cellar's page docs, where they show the texts; doc-4.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 No page or message says lume, in either language
- [x] #2 Photos and logos may load from files.canja.pt and from nowhere else
- [x] #3 The footer's links go to canja.pt
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- The footer says "Feito com Canja" and "Made with Canja", and links to `https://canja.pt/{language}/` and its privacy policy.
- The catalogue's WhatsApp message says "vi os vossos vinhos na Canja" and "I saw your wines on Canja". Page titles don't name the platform, so none changes.
- `next.config.ts`'s `remotePatterns` allows `files.canja.pt` alone, with a new end-to-end test that asks the built app's image optimiser for it and for another host.
- The tests' addresses and this repo's docs use `canja.pt`, with catalogues at `garrafeira.canja.pt` (CANJA-420).
- The tests' database (CANJA-442) and canja-infra's chart folder keep their names.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- Lands together with CANJA-420: until files are served from `files.canja.pt`, this image would refuse production's photos.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-cellar/pull/56
<!-- SECTION:FINAL_SUMMARY:END -->
