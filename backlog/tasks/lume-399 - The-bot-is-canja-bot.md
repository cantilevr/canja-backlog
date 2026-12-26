---
id: LUME-399
title: The bot is canja-bot
status: To Do
assignee: []
created_date: '2026-12-26T18:52:35Z'
labels:
  - lume-backlog
dependencies:
  - LUME-396
type: chore
ordinal: 320000
workflow_history:
  - at: '2026-12-26T18:52:36Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The `lume-bot` GitHub App records versions, moves tasks and lands milestones, with the secrets `LUME_BOT_CLIENT_ID` and `LUME_BOT_PRIVATE_KEY`, and `LUME_BOT_APP_ID` where it is used. The user renames the App and supplies a private key, since GitHub never shows an existing secret. The new secrets are added beside the old ones, which LUME-410 deletes once no repo reads them.

The App's name is also in its commits' identity, in doc updates' `allowed_bots` and in Argo CD's access to the infra repo.

Docs to update: doc-6, doc-7, and the infra repo's `docs/README.md` (The GitHub App), through LUME-400.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The bot's commits and pull requests are canja-bot's
- [ ] #2 Every repo that used a LUME_BOT_* secret can read its CANJA_BOT_* one
- [ ] #3 The bot still bypasses the rulesets it bypassed, and Argo CD still reads the infra repo
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
