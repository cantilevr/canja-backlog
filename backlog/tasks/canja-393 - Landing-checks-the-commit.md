---
id: CANJA-393
title: Landing checks the commit
status: Done
assignee: []
created_date: '2026-12-26T14:56:34Z'
updated_date: '2026-12-27T22:12:13Z'
field_updated_at:
  status: '2026-12-27T22:12:13.312Z'
  content: '2026-12-27T22:12:13.312Z'
labels:
  - canja-backlog
dependencies:
  - CANJA-380
  - CANJA-381
  - CANJA-382
  - CANJA-383
  - CANJA-384
  - CANJA-385
  - CANJA-386
  - CANJA-387
  - CANJA-388
  - CANJA-389
  - CANJA-390
  - CANJA-391
  - CANJA-392
type: chore
ordinal: 314000
workflow_history:
  - at: '2026-12-26T14:56:34Z'
    status: To Do
  - at: '2026-12-27T22:02:26Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T22:11:08Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T22:12:13Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3, 4, 5], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
Branch from `main`, pull request into `main`. Merge it after CANJA-380 to CANJA-392 are merged and before `chore/commit-hash-versions` lands: today's script refuses canja-api and canja-cellar heads with no `v*` tag. From then on a branch released the old way is rebased and rebuilt before it lands. If `main` moves first, the branch is rebased and canja-tokens, canja-api, canja-cli and canja-cellar are rebuilt with `--ref`, as CANJA-380, CANJA-382, CANJA-384 and CANJA-385 say. From the first merge of any task on `chore/commit-hash-versions` until that branch lands, no other integration branch releases in any repo. CANJA-378 and CANJA-379 start later, after chore/canja-domain.

New, in `scripts/land-milestone.sh`, only for a repo whose `main` would move:
- canja-api, canja-cellar: refuse unless `image.tag` in `environments/production/<repo>/values.yaml`, on canja-infra's branch of the same name (its `main` if there is none), is the head's full SHA.
- canja-tokens, canja-cli: refuse unless the head has a `v0.0.*` tag.
- Every other repo: nothing to check.

Goes away: the walk back through `no-release` commits, and the check for a release workflow.

Documents, in the same pull request. The Versions text below is agreed with the user; the rest is made to match it:
- doc-6: From task to production, Tasks with no milestone, Versions (First versions, Rebuilds and canja-tokens labels included), Using another repo's change, Until staging exists.
- doc-7: Commits, where `canja-bot` records a version; CI's oasdiff, label and manifest; Dependencies, where a major upgrade no longer marks a breaking lume package.
- doc-10: the install command names `@cantilevr/canja-cli`.
- README: "commits between two release tags".
- Skills: landing (`bump`, `major`, what is refused), task (the canja-tokens label).

doc-6's Versions section becomes, up to "Using another repo's change within a milestone":

**Versions**

What is deployed is named by its commit; what is published as a package has a number. CI sets both, and
nothing is written back into the repo.

| Repo | Named by | When |
|---|---|---|
| `canja-api`, `canja-cellar` | The commit's full SHA, as the image's tag | A merge into an integration branch |
| `canja-console`, `canja-site` | The commit's full SHA; Cloudflare Pages builds it | Every push |
| `canja-tokens`, `canja-cli` | The next number, tagged `v<version>` | A merge into an integration branch |
| `canja-api-client`, `canja-api-admin-client` | Each its own next number, tagged `api-client-v<version>` or `admin-client-v<version>` | A merge into an integration branch, when its spec file or its code changed since its newest tag |

- Numbers go 0.0.1, 0.0.2, 0.0.3: one more than the package's highest on GitHub Packages. A number says
  which is newer, never whether a change breaks: the app's checks say that when it upgrades.
- A run releases only when its commit is still the head of its integration branch. When two merges come
  close together, the second's release holds both.
- `canja-api`'s newest image is also tagged `latest`, which the apps' end-to-end tests run.
- Removing a token takes two steps: deprecate it, then remove it once no app uses it.

**Rebuilds**

A rebuild is a repo's release workflow run by hand on an integration branch. It releases the branch's
head as a merge releases its merge commit. `canja-console` and `canja-site` have none, as Cloudflare Pages
builds every commit pushed.

- It takes only an existing integration branch: never `main`, `refs/...`, a task branch
  (`canja-<n>/...`), a Renovate branch (`renovate/...`), a tag or a SHA.
- A head already released is not released again: the run says so and succeeds.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 Landing refuses, naming the repo, a canja-api or canja-cellar head that canja-infra doesn't record
- [x] #2 Landing refuses, naming the repo, a canja-tokens or canja-cli head with no 0.0.x tag
- [x] #3 Console, the site, the designs and canja-infra land with no release
- [x] #4 Landing a branch a second time passes
- [x] #5 The documents and skills describe versions, rebuilds and landing as they now work
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- `scripts/land-milestone.sh`: a repo whose `main` would move is refused when its head isn't released: for canja-api and canja-cellar, when canja-infra doesn't record the head's SHA as the image's tag; for canja-tokens and canja-cli, when the head has no `v0.0.*` tag. Nothing is checked in the other repos. The walk back through `no-release` commits and the check for a release workflow go away.
- doc-6's Versions becomes the text agreed in the task, and the rest of doc-6, doc-7, doc-10, the README and the landing and task skills are made to match it.
- The script is run as a dry run against the real branches, and against altered answers from GitHub for what it must refuse.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- A head is checked only where `main` would move, so landing a branch again, or going on after a landing that stopped halfway, isn't refused for a repo that already landed.
- `gh` can't read the image's tag out of canja-infra's YAML, so the script uses `yq`, which GitHub's Ubuntu runners have.
- Two documents the task doesn't list went stale with it, so they change here too: doc-5 names the packages `canja-api-client`, `canja-api-admin-client` and `canja-tokens`, and doc-6's "While lume becomes Canja" no longer says the packages keep the old name.
- doc-6's Versions, up to "Using another repo's change within a milestone", is the task's text as agreed.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-backlog/pull/123
<!-- SECTION:FINAL_SUMMARY:END -->
