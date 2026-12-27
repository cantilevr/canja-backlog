---
id: CANJA-384
title: 'canja-cli: every merge publishes the next number'
status: Done
assignee: []
created_date: '2026-12-26T14:56:31Z'
updated_date: '2026-12-27T16:38:28Z'
field_updated_at:
  status: '2026-12-27T16:38:28.618Z'
  content: '2026-12-27T16:38:28.618Z'
labels:
  - canja-cli
dependencies:
  - CANJA-381
type: chore
ordinal: 305000
workflow_history:
  - at: '2026-12-26T14:56:31Z'
    status: To Do
  - at: '2026-12-27T16:27:42Z'
    from: To Do
    status: In Progress
  - at: '2026-12-27T16:32:32Z'
    from: In Progress
    status: In Review
  - at: '2026-12-27T16:38:28Z'
    from: In Review
    status: Done
    checked: {ac: [1, 2, 3, 4], dod: [1, 2, 3]}
---

## Description

<!-- SECTION:DESCRIPTION:BEGIN -->
New:
- The new package's `repository.url` names the canja repo, which GitHub uses to link the two; the package may start private, so its access is set to match the old one's.
- The package is `@cantilevr/canja-cli`, in place of `@cantilevr/lume-cli`. Its command stays `lume` until CANJA-416.
- As canja-tokens (CANJA-380): the number is one more than its highest on GitHub Packages, 0.0.1 first; publish, then tag `v<version>` through GitHub's API; a run releases only when its commit is still its integration branch's head and has no `v0.0.*` tag, and otherwise publishes nothing and succeeds. The check is made once, just before publishing; a version that was published is always tagged. When two merges come close together, the first may publish nothing: the second's version holds both.
- A rebuild takes only the branch.
- The admin client goes from lume-api-admin-client 2.0.3 to canja-api-admin-client 0.0.x. Write the sentence for each refusal code it adds (`request.too_many` at least): `test/errors.test.ts` fails without one. The sentence is shown to the user in the pull request.

Goes away: `version.yml`, `scripts/version.ts` (and `scripts` in `tsconfig.json`'s `include` if the folder is left empty), `.github/actions/version`; the manifest and admin client comparisons; the `major` input; GitHub releases and their files. The `oclif manifest` step before publishing stays, since the package ships it.

Until this branch lands, rebuild with `gh workflow run release.yml --ref chore/commit-hash-versions -f branch=chore/commit-hash-versions`.
With the user's approval, already given, Claude removes `version`, and nothing else, from the ruleset's required checks just before this pull request merges, and compares the ruleset before and after.

Integration branch: chore/commit-hash-versions

Docs to update: canja-cli `docs/conventions.md` (CI, The next version), `docs/patterns/testing.md` (oasdiff).
The pull request's own "Docs to update" says none: CANJA-393 changes canja-backlog's documents.
<!-- SECTION:DESCRIPTION:END -->

## Acceptance Criteria
<!-- AC:BEGIN -->
- [x] #1 A merge publishes the next 0.0.x and tags its commit, whatever changed
- [x] #2 Installing canja-cli without naming a version gets the newest 0.0.x, and its commands work
- [x] #3 Re-running an older release publishes nothing, and a rebuild asks only for the branch
- [x] #4 A command refused for too many requests says so in its own sentence
<!-- AC:END -->

## Definition of Done
<!-- DOD:BEGIN -->
- [x] #1 Acceptance criteria verified
- [x] #2 CI green
- [x] #3 Docs to update noted, or none needed
<!-- DOD:END -->

## Implementation Plan

<!-- SECTION:PLAN:BEGIN -->
- The package becomes `@cantilevr/canja-cli`, with `repository.url` naming this repo. The command stays `lume`.
- `release.yml` follows canja-tokens' (CANJA-380): one more than the highest version on GitHub Packages, 0.0.1 first; publish, then tag `v<version>` through GitHub's API. A run publishes only when its commit is still its integration branch's head and has no `v0.0.*` tag. A rebuild takes only the branch. `oclif manifest` still runs before publishing.
- `scripts/version.ts`, `.github/actions/version` and `version.yml` go, with the comparisons, the `major` input and GitHub releases.
- The admin client goes from `lume-api-admin-client` 2.0.3 to `canja-api-admin-client` 0.0.1, with a sentence for each refusal code it adds.
- `docs/conventions.md`, `docs/patterns/` and the README match.
<!-- SECTION:PLAN:END -->

## Implementation Notes

<!-- SECTION:NOTES:BEGIN -->
- The admin client adds one refusal code. Its sentence, shown to whoever runs the command: **"Too many requests. Wait a minute, then run it again."** It exits 1, as every 4xx does.
- Today's API never sends it to a command: the admin key isn't limited, and a wrong key is refused with `auth.required` before the limit is checked. The client lists the code, so it needs a sentence. Cloudflare's own 429, for a flood from one address, isn't the API's problem JSON, so it still reads as `client.api.unexpected` and exits 3, as before.
- The new client also waits less: 5 seconds for each attempt and 10 for the whole call, retries included, where it was 30 seconds for each attempt.
- The release is canja-tokens', plus the token that reads the admin client and the `oclif manifest` step. The manifest is written after the version is set, since it holds it.
- The sentences that name the package say canja-cli; the command, `LUME_API_KEY` and `LUME_API_URL` stay until CANJA-416.
- actionlint rejects `queue`, which GitHub documents under `concurrency`; CI doesn't run it.
<!-- SECTION:NOTES:END -->

## Final Summary

<!-- SECTION:FINAL_SUMMARY:BEGIN -->
https://github.com/cantilevr/canja-cli/pull/21
<!-- SECTION:FINAL_SUMMARY:END -->
