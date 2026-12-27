---
id: CANJA-416
title: The command is canja
status: Done
assignee: []
created_date: '2026-12-26T18:52:41Z'
updated_date: '2026-12-27T23:24:07Z'
field_updated_at:
  status: '2026-12-27T23:24:07.694Z'
  content: '2026-12-27T23:24:07.694Z'
labels:
  - canja-cli
dependencies:
  - CANJA-413
type: chore
ordinal: 337000
workflow_history:
  - at: '2026-12-26T18:52:41Z'
    status: To Do
  - at: '2026-12-27T23:19:47Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T23:23:34Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T23:24:07Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The command `lume` becomes `canja`, `LUME_API_KEY` and `LUME_API_URL` become `CANJA_API_KEY` and `CANJA_API_URL`, and the code's own names (`LumeCommand`, the lint rules) follow. It takes the admin client of CANJA-413. The default address stays `api.lumeserve.com` until CANJA-423.

Integration branch: chore/canja-code

Docs to update: canja-cli's README and docs; doc-10, whose title is the old name.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 canja runs every command that lume ran, and its help names no lume command
- [x] #2 It reads CANJA_API_KEY and CANJA_API_URL
- [x] #3 No lume is left in the repo's code, apart from the default address
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- Take the admin client CANJA-413 publishes, and its `CanjaApiError`; send the key in `Canja-Api-Key`, and read `Canja-Trace-Id` in the tests' fake API.
- Rename the command to `canja`: the package's `bin`, oclif's `bin` and `dirname`, and the `--help` that CI runs on the installed tarball.
- Read `CANJA_API_KEY` and `CANJA_API_URL`; the old names stop working, with no alias.
- Rename the code's own names and files: `CanjaCommand` in `src/canja-command.ts`, and the lint plugin and its rules in `eslint/canja-plugin.ts`.
- What the tool prints says Canja too: its sentences name `canja` commands, and "new to lume" becomes "new to Canja". No later task covers this repo's texts, and the third criterion leaves only the address.
- Update the README and `docs/` to match.
- Left alone: the default address, `api.lumeserve.com` (CANJA-423).
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- It takes admin client `0.0.3`, the first with `CanjaApiError`; `0.0.2` was CANJA-412's.
- The tests load the commands from `dist/`, so an old build fails them after this rename: run `pnpm build` first.
- `LUME_API_KEY` is no longer read, so the key in your own environment has to be renamed to `CANJA_API_KEY`.
- The new headers need the API of CANJA-412, so this version can't call production until `chore/canja-code` lands.
- Console's and Cellar's end-to-end tests run the old command with its old settings until they take this version (CANJA-417, CANJA-418).
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-cli/pull/22
<!-- SECTION:FINAL_SUMMARY:END -->
