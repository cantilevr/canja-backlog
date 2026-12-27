---
id: CANJA-412
title: The API's settings, headers and tokens say canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:40Z'
updated_date: '2026-12-26T20:20:10Z'
field_updated_at:
  content: '2026-12-26T20:20:10.976Z'
labels:
  - canja-api
dependencies:
  - CANJA-411
type: chore
ordinal: 333000
workflow_history:
  - at: '2026-12-26T18:52:40Z'
    status: To Do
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
- [ ] #1 No setting, header, cookie, token prefix, metric or name in the code says lume, apart from the database's
- [ ] #2 Signing in, connecting an agent and calling the admin API work with the new names
- [ ] #3 The agents page and the nightly sweeps work with agents and sessions from before the change
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
