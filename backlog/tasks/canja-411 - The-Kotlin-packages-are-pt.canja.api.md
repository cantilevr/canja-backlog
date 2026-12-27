---
id: CANJA-411
title: The Kotlin packages are pt.canja.api
status: Done
assignee: []
created_date: '2026-12-26T18:52:39Z'
updated_date: '2026-12-27T22:39:18Z'
field_updated_at:
  status: '2026-12-27T22:39:18.295Z'
  content: '2026-12-27T22:39:18.295Z'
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
  - at: '2026-12-27T22:38:49Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T22:39:18Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [1, 2, 3]}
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
- [x] #1 No com.lumeserve is left in the repo, except in the migration that rewrites stored event types
- [x] #2 On a copy of production's schema history, the API starts and runs no migration again
- [x] #3 An event stored before the change and not yet delivered is delivered after it
- [x] #4 openapi.json, openapi-admin.json and mcp-tools.json are unchanged
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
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
- Only `event_type` stores a class name. `listener_id` is the listener's fixed name, a command's log row holds its use case's key, and an actor's JSON holds its `kind`.
- `V9` rewrites delivered rows too, so no stored event names a class that doesn't exist.
- No doc in this repo names a package, so none changed.
- After the deploy, once the old pod is gone, look for undelivered events the old pod stored after `V9` ran: `select id, listener_id, event_type, status, publication_date from platform.event_publication where event_type like 'com.lumeserve.%' and status <> 'COMPLETED'`. If any is there, run `V9`'s update again, by hand, as `lume_owner`; the retry job then delivers it.
  No alert shows these rows: a skipped row never gains attempts.
- If the deploy is rolled back, the old image skips the events already renamed until it is rolled forward, and stores new ones under the old name. `V9` won't run again, so the same query and update are needed after rolling forward.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-api/pull/162
<!-- SECTION:FINAL_SUMMARY:END -->
