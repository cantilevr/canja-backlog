---
id: CANJA-419
title: canja.pt is ready to use
status: Done
assignee: []
created_date: '2026-12-26T18:52:42Z'
updated_date: '2026-12-28T12:28:25Z'
field_updated_at:
  content: '2026-12-28T12:28:25.703Z'
  status: '2026-12-28T12:28:25.703Z'
labels:
  - canja-infra
dependencies: []
type: chore
ordinal: 340000
workflow_history:
  - at: '2026-12-26T18:52:42Z'
    status: To Do
  - at: '2026-12-28T12:28:25Z'
    from: To Do
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The user registered `canja.pt` at Dynadot. By the user, with Claude's steps: add it to Cloudflare, delete the records Cloudflare copies from Dynadot, point its nameservers there, let Terraform's token manage it, and add it as a sending domain in Resend (the free plan allows three). No pull request: its status is moved by hand. It can be done at any time.

Resend needs its records in the zone before it verifies the domain. They are added by hand and listed in the task, since CANJA-420 has to import them: Cloudflare refuses a second copy.

Integration branch: chore/canja-domain

Docs to update: canja-infra `docs/README.md` (One-time steps), through CANJA-420.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 canja.pt is active in Cloudflare
- [x] #2 Terraform's token can change it
- [x] #3 Resend shows it as verified
- [x] #4 The zone holds only the records listed in this task
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
The records added by hand to the `canja.pt` zone, for CANJA-420 to import. The zone holds no others:

| Type | Name | Value | Proxy |
|---|---|---|---|
| CNAME | `send.canja.pt` | `send.forge.rmta.net` | DNS only |
| CNAME | `rsend.canja.pt` | `rsend-euw1.forge.rmta.net` | DNS only |
| TXT | `resend._domainkey.canja.pt` | `p=MIGfMA0GCSqGSIb3DQEBAQUAA4GNADCBiQKBgQC2REn3hdwd26vuBSV78t4PI8iskvjoQ1LNpehEZdzs9s9vKNzrYz3/8QNv+uAUw76NuFQvgUwhBG6NygT3TNj+q/pwXvdRHp41dSXGJHhIDAFOfKnuOILKqbJAguQE2cfZlg0v3wfl7T3VWF9dp7GB/W9WNeahDOi5G7GPm0Ow+wIDAQAB` | n/a |

- There is no DMARC record: Resend doesn't need one to verify the domain, so CANJA-420 creates it.
<!-- SECTION:NOTES:END -->
