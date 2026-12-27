---
id: CANJA-380
title: 'canja-tokens: every merge publishes the next number'
status: Done
assignee: []
created_date: '2026-12-26T14:56:29Z'
updated_date: '2026-12-27T15:29:56Z'
field_updated_at:
  status: '2026-12-27T15:29:56.432Z'
  content: '2026-12-27T15:29:56.432Z'
labels:
  - canja-tokens
dependencies:
  - CANJA-410
type: chore
ordinal: 301000
workflow_history:
  - at: '2026-12-26T14:56:30Z'
    status: To Do
  - at: '2026-12-27T15:15:50Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T15:20:52Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T15:29:56Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Versions stop saying what kind of change they hold: nothing reads it, and a label decides it on every pull request.

New:
- The new package's `repository.url` names the canja repo, which GitHub uses to link the two; the package may start private, so its access is set to match the old one's.
- The package is `@cantilevr/canja-tokens`, in place of `@cantilevr/lume-tokens`, so its numbers start at 0.0.1 with nothing older in the way. Every other repo can read it.
- A merge into an integration branch publishes the next number and tags its commit. The number is one more than its highest on GitHub Packages, 0.0.1 first.
- Publish first, then create the tag `v<version>` through GitHub's API. If tagging fails, a re-run publishes the next number; a skipped number is fine.
- A run releases only when its commit is still the head of its integration branch and has no `v0.0.*` tag. Otherwise it says so, publishes nothing and succeeds. Older `v*` tags don't count as released. The check is made once, just before publishing; a version that was published is always tagged. When two merges come close together, the first may publish nothing: the second's version holds both.
- A rebuild takes only the branch, and keeps refusing anything that isn't an integration branch.

Goes away: `version.yml`; `scripts/version.sh`'s label logic; the `bump` input; GitHub releases; `no-release` in `renovate.json`. The labels themselves are deleted in CANJA-394.

Until this branch lands, rebuild with `gh workflow run release.yml --ref chore/commit-hash-versions -f branch=chore/commit-hash-versions`: without `--ref`, GitHub runs `main`'s old workflow. From the first merge of any task on `chore/commit-hash-versions` until that branch lands, no other integration branch releases in any repo. CANJA-378 and CANJA-379 start later, after chore/canja-domain.
With the user's approval, already given, Claude removes `version`, and nothing else, from the ruleset's required checks just before this pull request merges, and compares the ruleset before and after.

Integration branch: chore/commit-hash-versions

Docs to update: canja-tokens `docs/README.md` (Versions, Checks and releases). It keeps "deprecate a token before removing it".
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A merge publishes the next 0.0.x and tags its commit, with no label on the pull request
- [x] #2 Installing the package without naming a version gets the newest 0.0.x
- [x] #3 Re-running an older release publishes nothing
- [x] #4 A rebuild asks only for the branch
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- The package becomes `@cantilevr/canja-tokens`, with `repository.url` naming the canja repo.
- `scripts/version.sh` prints the next number: one more than the package's highest on GitHub Packages, 0.0.1 when there is none. Only a "not found" answer counts as none; any other error stops the release.
- `release.yml`, on a merge into an integration branch or by hand with only the branch: checks out the merge commit, or the branch's head; builds; then, just before publishing, checks that the commit is still the branch's head and has no `v0.0.*` tag, and otherwise says so, publishes nothing and succeeds. It publishes, then creates the tag through GitHub's API.
- `version.yml`, the labels in `scripts/version.sh`, the `bump` input, the GitHub release and Renovate's `no-release` label go away.
- `docs/README.md` (Versions, Checks and releases) and `README.md` follow.
- Just before the merge, `version` comes out of the ruleset's required checks. After it, the package's access is set to match the old one's, and the criteria are checked on the real releases.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The release runs wait in a queue (`queue: max`). By default GitHub keeps one waiting run and cancels it when another arrives, even one that has nothing to release, so a merge could have been left with no version. Found in the review.
- A merge into another task's branch (`canja-<n>/...`), as in a stack, releases nothing: it isn't an integration branch.
- GitHub's own token can tag a commit that changes workflows: it did for `v0.5.1`.
- `version` is still a required check here, and fails or never reports, since this pull request deletes it. It comes out of the ruleset just before the merge.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-tokens/pull/13
<!-- SECTION:FINAL_SUMMARY:END -->
