---
id: CANJA-426
title: The site says Canja, on canja.pt
status: Done
assignee: []
created_date: '2026-12-26T18:52:44Z'
updated_date: '2026-12-27T23:37:12Z'
field_updated_at:
  status: '2026-12-27T23:37:12.799Z'
  content: '2026-12-27T23:37:12.799Z'
labels:
  - canja-site
dependencies:
  - CANJA-393
type: chore
ordinal: 347000
workflow_history:
  - at: '2026-12-26T18:52:44Z'
    status: To Do
  - at: '2026-12-27T23:27:17Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T23:33:37Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T23:37:12Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Starts once chore/commit-hash-versions has landed. The home page, header, titles, not-found page, canonical and language addresses, sitemap and `robots.txt`. The legal texts are CANJA-427's. No design: the look, the colours and the Portuguese form of address stay as they are. Canja is feminine in Portuguese ("na Canja", doc-47).

Integration branch: chore/canja-domain

Docs to update: canja-site's docs, where they show the texts.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The home page, header, titles and not-found page say Canja, in both languages
- [x] #2 Canonical addresses, the sitemap and robots.txt use canja.pt
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
1. The home page's heading and title, the header, its link's name ("Canja, home", "Canja, início") and the not-found page's title and English link ("Go to Canja's home") say Canja, with its capital: doc-47 keeps `canja` for the logo, and the header is text.
2. Astro's `site` becomes `https://canja.pt`, which the canonical and language addresses and the sitemap follow; `robots.txt` names the sitemap there.
3. The end-to-end tests expect the new name and addresses, written first.
4. The README and the docs that show these texts and addresses change with them: conventions, layout, home, not found.
5. Unchanged: the legal texts, their page docs and the contact address in `src/provider.ts`, which the texts read (CANJA-427); the package's own name in `package.json` (chore/canja-code).
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- `chore/canja-domain` didn't exist in this repo; created from `main`, where chore/commit-hash-versions has landed.
- The home and the footer still show `privacidade@lumeserve.com` until CANJA-427 changes it; both land together. Only the comment in `src/provider.ts` changes here.
- The docs give `canja.pt` as production's address, which is true once CANJA-420 lands with this branch.
- The Portuguese home still says "Cellar", where doc-47 says "Garrafeira": not in this task, left to the user.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-site/pull/26
<!-- SECTION:FINAL_SUMMARY:END -->
