---
id: CANJA-411
title: The Kotlin packages are pt.canja.api
status: In Progress
assignee: []
created_date: '2026-12-26T18:52:39Z'
updated_date: '2026-12-27T22:27:04Z'
field_updated_at:
  content: '2026-12-27T22:27:04.772Z'
  status: '2026-12-27T22:27:04.772Z'
labels:
  - canja-api
dependencies:
  - CANJA-393
type: chore
ordinal: 332000
workflow_history:
  - at: '2026-12-26T18:52:39Z'
    status: To Do
  - at: '2026-12-27T22:27:04Z'
    from: To Do
    status: In Progress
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

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Move every source folder `com/lumeserve/api` to `pt/canja/api` (main, test and buildTest Kotlin, main and test resources), and replace `com.lumeserve` and `com/lumeserve` everywhere: packages, imports, `Schema.kt` and `Migrations.kt`'s paths, `spring.factories`, the test auto-configuration, `application.yaml`'s log customizer, the request attributes' names, `StructuralRules`' root, the Gradle group, and the path the emails are built into (`emails/src/build.tsx`, `.gitignore`).
- Regenerate the jOOQ classes with `-PwriteJooq`, and let Spotless sort the imports again.
- Leave every other old name: the addresses on `lumeserve.com`, `lume.*` settings, `lume-api`. They belong to later tasks.
- Add `platform`'s `V9`, which rewrites `event_publication.event_type` from `com.lumeserve.api.` to `pt.canja.api.` on every row, delivered or not. The existing migrations are moved byte for byte. `event_type` is the only stored class name: a listener's id, a command's use case and an actor's kind are names of their own.
- Check #2 and #3 with the real thing: the API built from `main` migrates a Postgres and stores an event whose delivery fails; then this branch's API starts on the same database.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
In progress.
<!-- SECTION:NOTES:END -->
