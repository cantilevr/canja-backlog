---
id: CANJA-399
title: The bot is canja-bot
status: Done
assignee: []
created_date: '2026-12-26T18:52:35Z'
updated_date: '2026-12-27T03:29:09Z'
field_updated_at:
  status: '2026-12-27T03:29:09.786Z'
  content: '2026-12-27T03:29:09.786Z'
labels:
  - canja-backlog
dependencies:
  - CANJA-396
type: chore
ordinal: 320000
workflow_history:
  - at: '2026-12-26T18:52:36Z'
    status: To Do
  - at: '2026-12-27T03:22:29Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T03:27:16Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T03:29:09Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The `cantilevr-lume-bot` GitHub App records versions, moves tasks and lands milestones, with the organisation secrets `LUME_BOT_CLIENT_ID` and `LUME_BOT_PRIVATE_KEY`. It becomes `canja-bot`, or `cantilevr-canja-bot` only if that name is taken. The user renames the App and supplies a private key, since GitHub never shows an existing secret. The new secrets are added beside the old ones, which CANJA-410 deletes once no repo reads them.

This repo's own workflows switch to the new secrets here, and `send-task-status.yml` takes either pair until CANJA-410. The App's name is also in its commits' identity and in doc updates' `allowed_bots`. Argo CD signs in with the App's id and private key, so the old key isn't deleted in GitHub while Argo CD's secret holds it.

Docs to update: doc-6, doc-7, and the infra repo's `docs/README.md` (The GitHub App), through CANJA-400.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The bot's commits and pull requests are canja-bot's
- [x] #2 The organisation has the CANJA_BOT_* secrets, with the same access as the old ones, and this repo's workflows use them
- [x] #3 The bot still bypasses the rulesets it bypassed, and Argo CD still reads the infra repo
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
1. The user renames the App to canja-bot and makes a new private key; the old key stays, since Argo CD signs in with it. The App's id and client ID do not change with its name, so the rulesets' bypasses and Argo CD's secret, which use them, are not touched.
2. The organisation gets `CANJA_BOT_CLIENT_ID` and `CANJA_BOT_PRIVATE_KEY`, for all repos as the old pair.
3. `task-status.yml` and `land-milestone.yml` read the new pair, and `allowed_bots` names canja-bot. `send-task-status.yml`, which every repo calls, reads the new pair and falls back to the old one until CANJA-410.
4. doc-6 and doc-7 name canja-bot.
5. Check: a token made from the new pair in this pull request's own status runs, the bot's commits' author, the rulesets before and after, and Argo CD in sync with the infra repo.

It merges only once the App is renamed and both secrets exist: the merged workflows read nothing else.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The name canja-bot was free. The App kept its id, client ID, installation and permissions.
- The old key is still active in GitHub: Argo CD signs in with it, and the code repos' workflows until each one's rename task.
- `allowed_bots` is only used when a code repo's task merges with docs to update, so its first real run is the first such merge.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-backlog/pull/120
<!-- SECTION:FINAL_SUMMARY:END -->
