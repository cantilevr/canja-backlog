---
id: LUME-420
title: Production is on canja.pt
status: To Do
assignee: []
created_date: '2026-12-26T18:52:42Z'
labels:
  - lume-infra
dependencies:
  - LUME-419
  - LUME-414
type: chore
ordinal: 341000
workflow_history:
  - at: '2026-12-26T18:52:42Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The whole zone moves: `canja.pt` and `www`, `console`, `api`, `files` and `argocd`, and catalogues at `garrafeira.canja.pt` in place of `cellar`. With it go the rate limits, the cache and redirect rules, bot settings, email records, `privacidade@`, the storage bucket's allowed origin, the uptime checks, and the API's addresses, cookie domain and sender.

Nothing redirects from `lumeserve.com`, which stops being served: only the user has links to it. It lands together with the rest of chore/canja-domain, since the apps have addresses in their code; a short interruption is expected.

Integration branch: chore/canja-domain

Docs to update: canja-infra `docs/README.md`; doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The site, Console, the API and files answer on canja.pt, and a seller's catalogue on garrafeira.canja.pt
- [ ] #2 A sign-in email arrives from canja.pt, passing SPF, DKIM and DMARC, and its link signs in
- [ ] #3 Mail to privacidade@canja.pt arrives
- [ ] #4 Uploading a photo from Console works
- [ ] #5 Argo CD's page still asks for a login first, and the uptime checks and rate limits cover the new addresses
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
