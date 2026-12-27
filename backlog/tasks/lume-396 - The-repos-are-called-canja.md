---
id: LUME-396
title: The repos are called canja
status: In Progress
assignee: []
created_date: '2026-12-26T18:52:35Z'
updated_date: '2026-12-27T02:46:46Z'
field_updated_at:
  content: '2026-12-26T20:20:05.684Z'
  status: '2026-12-27T02:46:46.949Z'
labels:
  - lume-backlog
dependencies:
  - LUME-395
type: chore
ordinal: 317000
workflow_history:
  - at: '2026-12-26T18:52:35Z'
    status: To Do
  - at: '2026-12-27T02:46:46Z'
    from: To Do
    status: In Progress
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The ten GitHub repos are renamed from `lume-*` to `canja-*`; the organisation stays `cantilevr`. Done with the user, through GitHub, with no pull request: its status is moved by hand.

- GitHub redirects links and git, but not reusable workflows: on each repo's `main` the calls fail until chore/canja-names lands; a task's own pull request works, since it holds the new file (LUME-434, LUME-401 to LUME-408).
- An old name is never used for a new repo, or its redirects stop.
- The code repos' ruleset leaves out `lume-*/*` task branches; it leaves out `canja-*/*` too. lume-brand's covers only `main` and stays as it is. Rulesets are compared before and after.
- Whether Cloudflare Pages keeps building a renamed repo isn't documented. LUME-435 makes new Pages projects either way.

From the rename until chore/canja-names lands, no other integration branch merges or releases in any code repo: images are named after the repo, and production still looks for the old names.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The ten repos are canja-*, and an old link opens the renamed repo
- [ ] #2 Where a ruleset leaves out lume-<n>/ branches it leaves out canja-<n>/ ones too, and otherwise each repo's rules are as before
- [ ] #3 The repos' secrets, required checks and settings are as before
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
