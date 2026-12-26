---
id: LUME-422
title: Agents see Canja, and the API's address is api.canja.pt
status: To Do
assignee: []
created_date: '2026-12-26T18:52:42Z'
labels:
  - lume-api
dependencies:
  - LUME-412
type: chore
ordinal: 343000
workflow_history:
  - at: '2026-12-26T18:52:43Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The name an agent is shown when it connects, the tools' descriptions, the spec's title and its server address. The user's agent connects again at the new address.

Integration branch: chore/canja-domain

Docs to update: canja-api's docs on MCP and the spec; doc-46.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 An agent connects at api.canja.pt/mcp and is shown Canja
- [ ] #2 No tool's description says lume
- [ ] #3 Both specs have the title Canja API and the address https://api.canja.pt
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
