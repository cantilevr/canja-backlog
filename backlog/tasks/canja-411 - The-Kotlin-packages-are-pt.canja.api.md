---
id: CANJA-411
title: The Kotlin packages are pt.canja.api
status: To Do
assignee: []
created_date: '2026-12-26T18:52:39Z'
updated_date: '2026-12-26T20:20:10Z'
field_updated_at:
  content: '2026-12-26T20:20:10.798Z'
labels:
  - canja-api
dependencies:
  - CANJA-393
type: chore
ordinal: 332000
workflow_history:
  - at: '2026-12-26T18:52:39Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Starts once chore/commit-hash-versions has landed. `com.lumeserve.api` becomes `pt.canja.api`, in Kotlin, resources, the Gradle group, generated jOOQ code and the structural rules. No behaviour and no other name changes. No other branch is open in the repo while it is in review.

Two things outlive a deploy:
- Flyway's history. The migrations move folder but keep their contents, and `Migrations.kt`'s path to the callbacks moves with them.
- `platform.event_publication.event_type`, which holds the event's full class name. Spring Modulith skips an event whose class no longer exists, with only a log line. A migration rewrites the old names. The old pod runs until the new one is ready and can still store one, so undelivered events with an old name are looked for after the deploy.

Integration branch: chore/canja-code

Docs to update: canja-api's docs, where they name a package.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No com.lumeserve is left in the repo, except in the migration that rewrites stored event types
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
