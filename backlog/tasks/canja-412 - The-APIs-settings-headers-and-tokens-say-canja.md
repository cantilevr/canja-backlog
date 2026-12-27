---
id: CANJA-412
title: The API's settings, headers and tokens say canja
status: Done
assignee: []
created_date: '2026-12-26T18:52:40Z'
updated_date: '2026-12-27T23:04:00Z'
field_updated_at:
  status: '2026-12-27T23:04:00.649Z'
  content: '2026-12-27T23:04:00.649Z'
labels:
  - canja-api
dependencies:
  - CANJA-411
type: chore
ordinal: 333000
workflow_history:
  - at: '2026-12-26T18:52:40Z'
    status: To Do
  - at: '2026-12-27T22:41:15Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T23:02:34Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T23:04:00Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Names that other parts read: the `lume.*` settings and their environment variables, `Lume-Api-Key`, `Lume-Trace-Id` and `Lume-Occurred-At`, the `lume_session` cookie, the `lume_at_`, `lume_rt_` and `lume-client-` prefixes, the `lume.*` metrics, the application's name, the image's jar and user, and the code's, scripts' and tests' own names (`LumeTransactionManager`, `lumeJson`). CANJA-414 changes the other side of the settings and metrics, and lands with it.

Only the user uses the platform today, so old sessions, agents and keys' header names stop working with no transition: everyone signs in and connects their agent again. Rows left by the old prefixes must not break a sweep or a list.

The database roles stay `lume_app` and `lume_owner` until CANJA-429. What people read stays "lume", and addresses stay on `lumeserve.com`, until chore/canja-domain.

From this merge until CANJA-417 and CANJA-418 merge, end-to-end tests on other branches of Console and Cellar fail, since the newest image no longer reads the old settings.

Integration branch: chore/canja-code

Docs to update: canja-api's docs that name them; doc-5, doc-7, doc-46.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 No setting, header, cookie, token prefix, metric or name in the code says lume, apart from the database's
- [x] #2 Signing in, connecting an agent and calling the admin API work with the new names
- [x] #3 The agents page and the nightly sweeps work with agents and sessions from before the change
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Rename what other parts read: the `lume.*` settings (so `LUME_*` in the environment), `Lume-Api-Key`, `Lume-Trace-Id`, `Lume-Occurred-At`, the `lume_session` cookie, the `lume_at_`, `lume_rt_` and `lume-client-` prefixes, the `lume.*` metrics, the application's name, and the image's jar and user. Then the code's, scripts' and tests' own names. The old names stop working, with no transition.
- Rows from before the change stay as they are, with no migration. The agents page reads a client's name, never its id, and the sweeps are plain SQL deletes, so neither reads a prefix. An old agent's id sent to the API is unknown, so it registers again.
- Sessions and tokens are stored as hashes without a prefix, so their sweeps don't change.
- Check the agents page and the sweeps on a database the previous build filled.
- Regenerate `openapi.json` and `openapi-admin.json`; update this repo's docs.
- Left alone: the database's name and roles (CANJA-429); what people and agents read, which is the emails, the spec's title, the MCP server's name and the tools' descriptions (CANJA-421, CANJA-422); addresses on `lumeserve.com`; `clients/` (CANJA-413); and the production buckets' names where the docs give them (CANJA-430).
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- An authorization an old agent left pending when this deploys is refused with `identity.oauth_client.unknown`, for the 10 minutes it would have lived. The agent could not have finished it: its id is unknown.
- An old agent stays on the agents page, not working, until it is disconnected or its refresh token expires, 30 days after its last refresh.
- Browsers keep the old `lume_session` cookie until it expires. The API ignores it.
- The tests' keystore, `agent-test.p12`, holds the same key and certificate under a new password, and the tests' admin key has a new hash.
- `afterMigrate.sql`'s advisory lock is renamed too. Flyway keeps no checksum of a callback.
- This can't reach production before CANJA-414: with the old settings, the new image doesn't start.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-api/pull/163
<!-- SECTION:FINAL_SUMMARY:END -->
