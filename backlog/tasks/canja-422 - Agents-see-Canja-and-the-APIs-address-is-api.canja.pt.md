---
id: CANJA-422
title: Agents see Canja, and the API's address is api.canja.pt
status: In Progress
assignee: []
created_date: '2026-12-26T18:52:42Z'
updated_date: '2026-12-28T12:51:14Z'
field_updated_at:
  content: '2026-12-28T12:51:14.656Z'
  status: '2026-12-28T12:51:14.656Z'
labels:
  - canja-api
dependencies:
  - CANJA-412
type: chore
ordinal: 343000
workflow_history:
  - at: '2026-12-26T18:52:43Z'
    status: To Do
  - at: '2026-12-28T12:51:14Z'
    from: To Do
    status: In Progress
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The name an agent is shown when it connects, the tools' descriptions, the spec's title and its server address. The user's agent connects again at the new address.

Starts once chore/canja-code has landed.

Integration branch: chore/canja-domain

Docs to update: canja-api's docs on MCP and the spec; doc-46.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 An agent connected to a local API is shown Canja
- [ ] #2 No tool's description says lume
- [ ] #3 Both specs have the title Canja API and the address https://api.canja.pt
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- The name an agent is shown becomes `Canja`: both MCP servers' name and the protected resource metadata's `resource_name`. "Read the account"'s description says Canja; no other tool's description says lume.
- Both specs get the title `Canja API` and the address `https://api.canja.pt`, and are generated again.
- Every other `lumeserve.com` address in this repo follows, as agreed with the user: `console.`, `files.` and `.canja.pt`, `garrafeira.canja.pt` in place of `cellar.`, and the documented sender, `Canja <no-reply@canja.pt>`. They are in the docs, two startup messages and the tests. No setting has a default, so production's values stay CANJA-420's.
- Connect an MCP client to a local API and read the name it is shown.
- Left alone: the emails' texts (CANJA-421), the database's name and roles (CANJA-429), the buckets' names (CANJA-430), and `V9`, which has to name the old packages.
<!-- SECTION:PLAN:END -->
