---
id: LUME-396
title: The repos are called canja
status: To Do
assignee: []
created_date: '2026-12-26T18:52:35Z'
labels:
  - lume-backlog
dependencies:
  - LUME-395
type: chore
ordinal: 317000
workflow_history:
  - at: '2026-12-26T18:52:35Z'
    status: To Do
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The ten GitHub repos are renamed from `lume-*` to `canja-*`; the organisation stays `cantilevr`. Done with the user, through GitHub, with no pull request: its status is moved by hand.

- GitHub redirects links and git, but not reusable workflows: each repo's task status stops until its own task (LUME-400 to LUME-408) merges.
- An old name is never used for a new repo, or its redirects stop.
- Each code repo's ruleset leaves out `lume-*/*` task branches; it leaves out `canja-*/*` too. Rulesets are compared before and after.
- Whether Cloudflare Pages keeps building a renamed repo isn't documented. LUME-400 makes new Pages projects either way.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [ ] #1 The ten repos are canja-*, and an old link opens the renamed repo
- [ ] #2 In every code repo a canja-<n>/ branch can be pushed to directly, and main and integration branches still can't
- [ ] #3 The repos' secrets, required checks and settings are as before
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [ ] #1 Acceptance criteria verified
- [ ] #2 CI green
- [ ] #3 Docs to update noted, or none needed
<!-- DOD:END -->
