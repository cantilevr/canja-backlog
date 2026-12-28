---
id: CANJA-422
title: Agents see Canja, and the API's address is api.canja.pt
status: Done
assignee: []
created_date: '2026-12-26T18:52:42Z'
updated_date: '2026-12-28T13:29:31Z'
field_updated_at:
  status: '2026-12-28T13:29:31.237Z'
  content: '2026-12-28T13:29:31.237Z'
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
  - at: '2026-12-28T13:03:48Z'
    from: In Progress
    status: In Review
  - at: '2026-12-28T13:29:31Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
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
- [x] #1 An agent connected to a local API is shown Canja
- [x] #2 No tool's description says lume
- [x] #3 Both specs have the title Canja API and the address https://api.canja.pt
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- The name an agent is shown becomes `Canja`: both MCP servers' name and the protected resource metadata's `resource_name`. "Read the account"'s description says Canja; no other tool's description says lume.
- Both specs get the title `Canja API` and the address `https://api.canja.pt`, and are generated again.
- Every other `lumeserve.com` address in this repo follows, as agreed with the user: `console.`, `files.` and `.canja.pt`, `garrafeira.canja.pt` in place of `cellar.`, and the documented sender, `Canja <no-reply@canja.pt>`. They are in the docs, two startup messages and the tests. No setting has a default, so production's values stay CANJA-420's.
- Connect an MCP client to a local API and read the name it is shown.
- Left alone: the emails' texts (CANJA-421), the database's name and roles (CANJA-429), the buckets' names (CANJA-430), and `V9`, which has to name the old packages.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The user agreed that this task takes every other `lumeserve.com` address in this repo, since no task on the branch named them.
- `docs/configuration.md` names a second production bucket, `lume-files-private`. CANJA-430 names only `lume-files`, and no other task names the private one.
- The CORS test's `OLD_CONSOLE` is now `SIBLING`: Console was never at `app.` on `canja.pt`, and what the test proves is that another subdomain of the same site is refused.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-api/pull/165
<!-- SECTION:FINAL_SUMMARY:END -->
