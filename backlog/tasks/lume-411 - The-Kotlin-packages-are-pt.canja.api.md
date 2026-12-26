---
id: LUME-411
title: The Kotlin packages are pt.canja.api
status: To Do
assignee: []
created_date: '2026-12-26T18:52:39Z'
labels:
  - lume-api
dependencies:
  - LUME-393
type: chore
ordinal: 332000
workflow_history:
  - at: '2026-12-26T18:52:39Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Starts once chore/commit-hash-versions has landed. `com.lumeserve.api` becomes `pt.canja.api`, in Kotlin, resources, the Gradle group, generated jOOQ code and the structural rules. A move only: no behaviour, no other name. No other branch is open in the repo while it is in review.

Two things outlive a deploy and could hold the old names: Flyway's history, whose migrations move folder but must keep their contents, and `platform.event_publication`, which stores a `listener_id` and the event waiting for it.

Integration branch: chore/canja-code

Docs to update: canja-api's docs, where they name a package.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No com.lumeserve is left in the repo
- [ ] #2 On a copy of production's schema history, the API starts and runs no migration again
- [ ] #3 An event stored before the change and not yet delivered is delivered after it
- [ ] #4 openapi.json, openapi-admin.json and mcp-tools.json are unchanged
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
