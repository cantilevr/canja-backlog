---
id: CANJA-410
title: The old names are no longer accepted
status: To Do
assignee: []
created_date: '2026-12-26T18:52:39Z'
updated_date: '2026-12-26T20:20:15Z'
field_updated_at:
  content: '2026-12-26T20:20:15.478Z'
labels:
  - canja-backlog
dependencies:
  - CANJA-398
  - CANJA-409
type: chore
ordinal: 331000
workflow_history:
  - at: '2026-12-26T18:52:39Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Takes back what CANJA-395 allowed, once every repo uses the new names and chore/canja-names has landed. The `LUME_BOT_*` secrets are listed and deleted with the user's approval.

Starts once CANJA-436 has landed too.

Docs to update: doc-6.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The workflows, scripts and rulesets accept canja names only
- [ ] #2 No LUME_BOT_* secret is left
- [ ] #3 A task goes from draft pull request to Done, docs applied, with only the new names
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
