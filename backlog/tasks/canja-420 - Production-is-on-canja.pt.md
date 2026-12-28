---
id: CANJA-420
title: Production is on canja.pt
status: Done
assignee: []
created_date: '2026-12-26T18:52:42Z'
updated_date: '2026-12-28T13:29:18Z'
field_updated_at:
  status: '2026-12-28T13:29:18.740Z'
  content: '2026-12-28T13:29:18.740Z'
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
  - at: '2026-12-28T13:01:20Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T13:29:18Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3, 4, 5], dod: [1, 2, 3]}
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
- [x] #1 The site, Console, the API and files answer on canja.pt, and a seller's catalogue, with its photos, on garrafeira.canja.pt
- [x] #2 A sign-in email arrives from Canja at canja.pt, passing SPF, DKIM and DMARC, and its link signs in; mail to privacidade@canja.pt arrives
- [x] #3 Console calls api.canja.pt and uploads a photo, and its shared link and legal links open
- [x] #4 An agent connects at api.canja.pt/mcp and is shown Canja
- [x] #5 Argo CD's page still asks for a login first, and the uptime checks, rate limits and cache rules cover the new addresses
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Point Terraform's one zone lookup at `canja.pt`, so everything held per zone moves with it: settings, bot settings, the rate limit, redirect and cache rules, DNS records, Email Routing and its rule. `lumeserve.com`'s records, rules and Email Routing are deleted, and nothing redirects from it.
- Move the addresses outside the zone lookup: the tunnel's hostnames, Access's domain, the files bucket's custom domain and CORS origin, the two Pages domains, Console's build variables, and the uptime checks. Catalogues are at `garrafeira.canja.pt`.
- Import the three Resend records CANJA-419 added by hand, under new resource names, by their ids. `canja.pt`'s DKIM key replaces the old one in `resend.auto.tfvars`. DMARC is created.
- Turn Email Routing on for `canja.pt` by creating it: the old import block goes, since this zone doesn't have it on.
- Give the API, lume-cellar and Argo CD their new addresses, and the API its sender, `Canja <no-reply@canja.pt>`.
- Update `docs/README.md`, with CANJA-419's one-time steps.
- Merge last on `chore/canja-domain`. After landing, once the apply has succeeded, run Console's production build again.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- Names of resources that say `lume` stay: other tasks rename them.
- The imports use fixed ids: Terraform evaluates an import's id on every plan, so an id looked up by name would fail them all if a record were ever missing or doubled.
- Once the landing's apply has succeeded, the three import blocks can be removed in any later pull request.
- The provider does nothing when it deletes a zone setting or the bot settings, so `lumeserve.com` keeps its own. Harmless: nothing is served there.
- The files bucket's lifecycle rules change order in the plan, as in earlier plans (CANJA-281); it isn't this task's.
- `CLOUDFLARE_API_TOKEN` keeps `lumeserve.com` until the apply has succeeded, since the deletions need it. The plan only proves it can read both zones.
- During the landing, an urgent page may come from the uptime checks moving before the new addresses answer, and a name looked up before its record exists can seem missing for up to 30 minutes.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-infra/pull/67
<!-- SECTION:FINAL_SUMMARY:END -->
