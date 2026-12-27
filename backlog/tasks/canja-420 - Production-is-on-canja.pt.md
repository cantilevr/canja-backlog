---
id: CANJA-420
title: Production is on canja.pt
status: To Do
assignee: []
created_date: '2026-12-26T18:52:42Z'
updated_date: '2026-12-26T20:27:38Z'
field_updated_at:
  content: '2026-12-26T20:27:38.868Z'
labels:
  - canja-infra
dependencies:
  - CANJA-419
  - CANJA-421
  - CANJA-422
  - CANJA-423
  - CANJA-424
  - CANJA-425
  - CANJA-427
type: chore
ordinal: 341000
workflow_history:
  - at: '2026-12-26T18:52:42Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The whole zone moves: `canja.pt` and `www`, `console`, `api`, `files` and `argocd`, and catalogues at `garrafeira.canja.pt` in place of `cellar`. With it go the rate limits, the cache and redirect rules, bot settings, email records, `privacidade@`, the storage bucket's allowed origin, the uptime checks, and the API's addresses, cookie domain and sender, `Canja <no-reply@canja.pt>`. The records CANJA-419 added by hand are imported under new resource names, since Terraform ignores an import for a name already in its state; the plan must show them as imported.

Nothing redirects from `lumeserve.com`, which stops being served: only the user has links to it. It merges last and lands with the rest of chore/canja-domain, since the apps have addresses in their code; a short interruption is expected. Landing moves this repo last, so Console is built before its addresses change in Terraform, and a changed build setting starts no build: once the apply has succeeded, Console's production build is run again.

Starts once chore/canja-code has landed. Its criteria are seen in production after the landing. Before the merge, the Terraform plan and the rendered charts are read for them.

Integration branch: chore/canja-domain

Docs to update: canja-infra `docs/README.md`; doc-5.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The site, Console, the API and files answer on canja.pt, and a seller's catalogue, with its photos, on garrafeira.canja.pt
- [ ] #2 A sign-in email arrives from Canja at canja.pt, passing SPF, DKIM and DMARC, and its link signs in; mail to privacidade@canja.pt arrives
- [ ] #3 Console calls api.canja.pt and uploads a photo, and its shared link and legal links open
- [ ] #4 An agent connects at api.canja.pt/mcp and is shown Canja
- [ ] #5 Argo CD's page still asks for a login first, and the uptime checks, rate limits and cache rules cover the new addresses
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
