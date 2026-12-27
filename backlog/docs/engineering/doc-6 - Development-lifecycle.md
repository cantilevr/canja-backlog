---
id: doc-6
title: Development lifecycle
created_date: '2026-11-20T12:31:00Z'
updated_date: '2026-12-27T22:09:46Z'
type: guide
---
How work goes from a task to production, across every repo.

## One milestone at a time

One milestone is implemented at a time. While it is, the next one is prepared in `canja-backlog`: its
tasks refined, its designs and assets made, so implementation always starts from a milestone that is
ready.

## From task to production

```mermaid
flowchart LR
  task[Task branch<br/>canja-12/add-wines] -->|squash| int[Integration branch<br/>cellar/catalogue]
  int -->|release| staging[Staging]
  staging -->|land milestone| main[main in every repo]
  main -->|promote| prod[Production]
```

1. **Plan.** The milestone and its tasks are in `canja-backlog`. A task that needs another repo's change
   depends on that task (CANJA-13 depends on CANJA-12).
2. **Implement.** Every repo the milestone touches gets an integration branch from `main`, named after
   the milestone (`cellar/catalogue`). Each task is a branch from it (`canja-12/add-wines`) and a
   pull request back into it. CI must pass, and the pull request is squashed: one commit per task.
3. **Release.** Each task merge releases the repo it changed (see Versions). Packages are published. A
   deployable's image is tagged with its commit, the tag is committed to `environments/staging/` in
   `canja-infra`, and Argo CD deploys it to staging. Console's staging is the Cloudflare Pages preview
   of its integration branch, served at `console.staging.lumeserve.com` so the session cookie reaches
   `api.staging.lumeserve.com`.
4. **Review on staging.** Staging is always `main` plus one integration branch and nothing else: the
   running milestone's, or a task's own while it is reviewed (see Tasks with no milestone). What is on it
   is tried as it will reach production.
5. **Land and promote.** The "land milestone" workflow fast-forwards every repo's `main` to its
   integration branch, then copies staging's image tags into `environments/production/`. Argo CD deploys them.
   It refuses a branch whose head is not released (see Tasks with no milestone). For a milestone, it
   marks the deliverable Delivered, with the date, in its release document, unless it is told not to
   (`deliver` off), as for a milestone still running (see Until staging exists).

Production runs exactly the images staging ran: the same commits, the same SHAs, nothing rebuilt.
Configuration and data differ between the two; configuration differences are a diff between the two
environment folders.

## Tasks with no milestone

A code repo's task with no milestone (a chore, bug, docs or spike task) gets an integration branch of
its own from `main`, named after its type and what it does (`chore/renovate-own-packages`); the task's
description names it (`Integration branch: chore/renovate-own-packages`). Tasks that belong together
share it in every repo they touch, as a milestone's tasks share theirs. It goes through the same steps
as a milestone: each task is a branch from it and a pull request back into it, each merge releases, and
the "land milestone" workflow, given the branch, fast-forwards `main` to it.

While it is reviewed, staging runs `main` plus that branch only, and the running milestone comes off
staging. Once it lands, the running milestone rebases onto the new `main`, is rebuilt, and
staging deploys it again. Either kind of integration branch rebases onto `main` before it lands whenever
`main` has moved under it.

A rebase gives the branch a new head, not released yet. It is released by running, by hand, the release
workflow of each repo it rebased in that has one (see Rebuilds). In each repo whose `main` would move, the "land
milestone" workflow checks that the branch's head is released, and refuses the branch, naming each repo
where it isn't:

| Repo | The head is released when |
|---|---|
| `canja-api`, `canja-cellar` | `canja-infra`'s branch of the same name, or its `main` if there is none, records the head's full SHA as the image's tag, in `environments/production/<repo>/values.yaml` |
| `canja-tokens`, `canja-cli` | It has a `v0.0.*` tag |
| Every other repo | Nothing to check |

## Task status

A task's status follows its pull request; nobody moves it by hand, except to Blocked. A code repo's
CI tells `canja-backlog` each stage of the task's pull request with a `repository_dispatch` event of
type `task-status`, whose payload names the task, the stage and the pull request:
`{"task": "CANJA-<n>", "stage": "<stage>", "repo": "<repo>", "pr": <number>}`.

| Stage | Sent when | Status |
|---|---|---|
| `started` | The task's pull request opens as a draft | In Progress |
| `ready` | It is marked ready for review, or opens as a normal pull request | In Review |
| `merged` | It merges into its integration branch | Done, with its acceptance criteria and Definition of Done ticked, and its final summary linking the pull request |

Agents write a task's plan and implementation notes in its pull request's "Plan" and "Implementation
notes" sections. On every event, `canja-backlog`'s own workflow copies them into the task's
implementation plan and implementation notes, and commits as `canja-bot`, one event at a time:
`CANJA-<n>: move to <status>`, or `CANJA-<n>: update the plan and notes` when only they changed. An
event that changes nothing makes no commit. A task never moves back: an event for a stage behind the
task's status leaves the status as it is.

A task whose work is parked, waiting on something outside the task, is moved to Blocked by hand. Its
pull request stays a draft, and the task's implementation notes say what it waits for. Blocked ranks
with In Progress: `ready` and `merged` still move it on, `started` leaves it Blocked.

A repo sends the events with one file, `.github/workflows/report-task-status.yml`, which calls
`canja-backlog`'s reusable workflow on its pull requests:

```yaml
on:
  pull_request:
    types: [opened, ready_for_review, closed]
permissions: {}
jobs:
  send:
    uses: cantilevr/canja-backlog/.github/workflows/send-task-status.yml@main
    secrets: inherit
```

`canja-backlog`'s own file calls it as `./.github/workflows/send-task-status.yml`, so its pull requests
run the version they change.

A task branch is `canja-<n>/<what-it-does>`; its pull request's base is its integration branch: its
milestone's, or its own when it has no milestone (see Tasks with no milestone). That is any base other
than `main`, except in `canja-backlog`, where it is `main`.
A task updates its own repo's docs in its pull request. Agents never write to `canja-backlog` from a code
repo: what a task changes in `canja-backlog`'s documents goes in the "Docs to update" section of its pull
request, and is applied when it merges (see Doc updates). Squash commits take the pull
request's title only. Anything reading the board pulls `canja-backlog` first.

## canja-backlog's own tasks

A task in `canja-backlog` (its workflows, scripts and skills) has no integration branch: its branch
comes from `main` and its pull request goes back into `main`, since GitHub runs its workflows only from
there. It changes the documents it makes stale in its own pull request; any other change to a document is
a `CANJA-0` commit agreed with the user.

## While lume becomes Canja

Not renamed yet, so the documents still give the old name: the addresses on `lumeserve.com`, the
`lume` command, the API's and the apps' settings, cookies, metrics and storage names, and everything
named in the cluster and the infrastructure's accounts.

## Doc updates

When a code repo's task pull request merges into its integration branch, `canja-backlog`'s task status
workflow applies its "Docs to update":

```mermaid
flowchart LR
  merged[Task pull request merged] --> docs{Docs to update}
  docs -->|none| stop[Nothing]
  docs -->|items| agent[Agent applies them]
  agent -->|files changed| pr[Pull request in canja-backlog]
  agent -->|nothing changed| comment[Comment on the task pull request]
  pr -->|the user merges| main[canja-backlog main]
```

The doc pull requests form one GitHub stack: each new one is based on the newest open one that no
other is based on, and joins its stack, or is based on `main` when none is open.

```mermaid
flowchart BT
  a[docs/canja-api-12] --> main[main]
  b[docs/canja-console-40] --> a
  c[docs/canja-api-13] --> b
```

1. It reads the section; "none" ends here.
2. An agent (Claude Code's GitHub Action, on the user's subscription token) applies it, following
   `plugin/skills/doc-updates/SKILL.md`.
3. The result is a pull request in `canja-backlog`, `CANJA-<n>: apply the docs of <repo>#<pr>`, from the
   branch `docs/<repo>-<pr>`, on top of the stack. Its description lists what was applied, and asks
   about any item it could not settle, or that concerns another code repo's docs. If the agent fails, a
   draft pull request on the same branch, also on top of the stack, lists the items to apply by hand.
   When the agent changes no file, there is no pull request: its description, saying why each item
   already holds, goes on the task pull request as a comment.

Task status runs stack doc pull requests one at a time, oldest first. The user merges the stack from
the bottom, each pull request squashed, and GitHub rebases the ones above onto `main`.

The documents describe `main` plus every integration branch not yet landed. The "land milestone"
workflow refuses to land while a doc pull request is open, or while a task status run is still going,
so the next milestone starts on current documents. When CI cannot run the agent, the doc-updates skill applies the same items in a local
session with the user.

## Versions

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

### Rebuilds

A rebuild is a repo's release workflow run by hand on an integration branch. It releases the branch's
head as a merge releases its merge commit. `canja-console` and `canja-site` have none, as Cloudflare Pages
builds every commit pushed.

- It takes only an existing integration branch: never `main`, `refs/...`, a task branch
  (`canja-<n>/...`), a Renovate branch (`renovate/...`), a tag or a SHA.
- A head already released is not released again: the run says so and succeeds.

## Using another repo's change within a milestone

A task that needs a package published earlier in the same milestone installs its number itself; Renovate
only watches `main`. A number is public from the moment its task merges. If review later changes that
code, the fix is the next number; nothing is withdrawn.

## Until staging exists

Production is `main`, in every repo: Argo CD follows `canja-infra`'s `main`, Console's Cloudflare Pages
production branch is `canja-console`'s `main`, and Terraform applies only from `canja-infra`'s `main`.

- A task merge commits its image's tag to `environments/production/` on `canja-infra`'s
  integration branch. It reaches production when that branch reaches `main`.
- While a milestone runs, you fast-forward each repo's `main` to its integration branch whenever enough
  of the milestone is worth seeing in production: the "land milestone" workflow with `deliver` off, which
  makes every check landing makes and leaves the release document as it is. Work goes on in the
  integration branch, and landing fast-forwards what is left, marking the deliverable Delivered.
- A task with no milestone lands from its own integration branch (see Tasks with no
  milestone); landing a branch again fast-forwards only what changed since.
