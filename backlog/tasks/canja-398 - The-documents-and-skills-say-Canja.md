---
id: CANJA-398
title: The documents and skills say Canja
status: Done
assignee: []
created_date: '2026-12-26T18:52:35Z'
updated_date: '2026-12-27T03:18:57Z'
field_updated_at:
  status: '2026-12-27T03:18:57.835Z'
  content: '2026-12-27T03:18:57.835Z'
labels:
  - canja-backlog
dependencies:
  - CANJA-397
type: chore
ordinal: 319000
workflow_history:
  - at: '2026-12-26T18:52:35Z'
    status: To Do
  - at: '2026-12-27T03:13:23Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T03:16:05Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T03:18:57Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The documents, the README, `CLAUDE.md` and the skills call the platform Canja and the repos `canja-*`. Brand (doc-47) says that code and repos keep their own names, which is no longer so; product names in code stay in English (`canja-cellar`, while customers read Garrafeira). Local paths stay `lume-backlog` until CANJA-409 moves the folders, `BACKLOG_CWD=../lume-backlog` in the task skill included. Addresses stay on `lumeserve.com` until CANJA-428. Package, command and settings names change in the documents as the tasks that rename them merge.

Docs to update: all of them, in this task's own pull request.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 No document, skill or README calls the platform lume or a repo lume-*, except where it tells history or names something not yet renamed
- [x] #2 Brand says the code and the repos use Canja, with product names in English
- [x] #3 The skills' commands work with the new repo names and today's folders
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
1. A script, run once and not kept, changes the platform's name and the repos' names in the documents, the README, `CLAUDE.md` and the skills, saving documents through `scripts/save-doc.sh`. Planned apps with no repo yet (`lume-pos` and the others) change too, titles included.
2. What still runs under the old name keeps it, until its own task: addresses, `@cantilevr/lume-*` packages, the `lume` command, `lume-bot`, cookies, metrics, browser storage, the cluster's, database's and buckets' names, Grafana's alert names, and the folders on this Mac.
3. By hand: Brand's sentence on code and repos; doc-11, which tells repos from their folders; doc-6's transition section, which lists what still says lume; and the skills' commands.
4. The places in this repo that say the same and no other task covers: the pull request template, the workflows' comments that name this repo, the plugin's descriptions, and the board's title.
5. Check by listing every lume left and why it stays, and by running the skills' commands that only read, with the new repo names, from today's folders.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- doc-10's title is now canja-cli, the repo's name. CANJA-416 names that title in its "Docs to update": only the command is left for it.
- The backlog CLI changes a document's title but keeps its file name, so the six app documents' files were renamed with git.
- Grafana's two alerts are quoted by the name they have today, `lume-cellar unreachable` and `lume-cellar keeps restarting`.
- The parent `CLAUDE.md`, in no repo, still says lume: it is not part of this pull request.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-backlog/pull/119
<!-- SECTION:FINAL_SUMMARY:END -->
