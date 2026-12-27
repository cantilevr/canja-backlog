---
id: CANJA-398
title: The documents and skills say Canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:35Z'
updated_date: '2026-12-26T20:20:06Z'
field_updated_at:
  content: '2026-12-26T20:20:06.043Z'
labels:
  - canja-backlog
dependencies:
  - CANJA-397
type: chore
ordinal: 319000
workflow_history:
  - at: '2026-12-26T18:52:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The documents, the README, `CLAUDE.md` and the skills call the platform Canja and the repos `canja-*`. Brand (doc-47) says that code and repos keep their own names, which is no longer so; product names in code stay in English (`canja-cellar`, while customers read Garrafeira). Local paths stay `lume-backlog` until CANJA-409 moves the folders, `BACKLOG_CWD=../lume-backlog` in the task skill included. Addresses stay on `lumeserve.com` until CANJA-428. Package, command and settings names change in the documents as the tasks that rename them merge.

Docs to update: all of them, in this task's own pull request.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 No document, skill or README calls the platform lume or a repo lume-*, except where it tells history or names something not yet renamed
- [ ] #2 Brand says the code and the repos use Canja, with product names in English
- [ ] #3 The skills' commands work with the new repo names and today's folders
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
