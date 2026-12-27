---
id: CANJA-396
title: The repos are called canja
status: Done
assignee: []
created_date: '2026-12-26T18:52:35Z'
updated_date: '2026-12-27T02:53:00Z'
field_updated_at:
  status: '2026-12-27T02:53:00.160Z'
  content: '2026-12-27T02:53:00.160Z'
labels:
  - canja-backlog
dependencies:
  - CANJA-395
type: chore
ordinal: 317000
workflow_history:
  - at: '2026-12-26T18:52:35Z'
    status: To Do
  - at: '2026-12-27T02:46:46Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T02:53:00Z'
    from: In Progress
    status: Done
    checked: {ac: [1, 2, 3], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
The ten GitHub repos are renamed from `lume-*` to `canja-*`; the organisation stays `cantilevr`. Done with the user, through GitHub, with no pull request: its status is moved by hand.

- GitHub redirects links and git, but not reusable workflows: on each repo's `main` the calls fail until chore/canja-names lands; a task's own pull request works, since it holds the new file (CANJA-434, CANJA-401 to CANJA-408).
- An old name is never used for a new repo, or its redirects stop.
- The code repos' ruleset leaves out `lume-*/*` task branches; it leaves out `canja-*/*` too. lume-brand's covers only `main` and stays as it is. Rulesets are compared before and after.
- Whether Cloudflare Pages keeps building a renamed repo isn't documented. CANJA-435 makes new Pages projects either way.

From the rename until chore/canja-names lands, no other integration branch merges or releases in any code repo: images are named after the repo, and production still looks for the old names.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 The ten repos are canja-*, and an old link opens the renamed repo
- [x] #2 Where a ruleset leaves out lume-<n>/ branches it leaves out canja-<n>/ ones too, and otherwise each repo's rules are as before
- [x] #3 The repos' secrets, required checks and settings are as before
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
Done 2026-12-27, with no pull request. Settings, secret names, environments, collaborators and rulesets were compared before and after: the only difference is the canja-*/* exclusion in the eight code repos. Old links, git and Argo CD follow GitHub's redirects. Images and packages keep their lume names. Docs to update: none.
<!-- SECTION:NOTES:END -->
