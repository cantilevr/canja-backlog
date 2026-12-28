---
id: CANJA-420
title: Production is on canja.pt
status: In Progress
assignee: []
created_date: '2026-12-26T18:52:42Z'
updated_date: '2026-12-28T12:48:19Z'
field_updated_at:
  content: '2026-12-28T12:48:19.877Z'
  status: '2026-12-28T12:48:19.877Z'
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
  - at: '2026-12-28T12:48:19Z'
    from: To Do
    status: In Progress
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

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Point Terraform's one zone lookup at `canja.pt`, so everything held per zone moves with it: settings, bot settings, the rate limit, redirect and cache rules, DNS records, Email Routing and its rule. `lumeserve.com`'s are deleted, and nothing redirects from it.
- Move the addresses outside the zone lookup: the tunnel's hostnames, Access's domain, the files bucket's custom domain and CORS origin, the two Pages domains, Console's build variables, and the uptime checks. Catalogues are at `garrafeira.canja.pt`.
- Import the three Resend records CANJA-419 added by hand, under new resource names, finding their ids by name. `canja.pt`'s DKIM key replaces the old one in `resend.auto.tfvars`. DMARC is created.
- Turn Email Routing on for `canja.pt` by creating it: the old import block goes, since this zone doesn't have it on.
- Give the API, lume-cellar and Argo CD their new addresses, and the API its sender, `Canja <no-reply@canja.pt>`.
- Update `docs/README.md`, with CANJA-419's one-time steps.
- Merge last on `chore/canja-domain`. After landing, once the apply has succeeded, run Console's production build again.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- Names of resources that say `lume` stay: other tasks rename them.
<!-- SECTION:NOTES:END -->
