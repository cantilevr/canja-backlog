#!/usr/bin/env bash
# Fast-forwards the main of every canja-* repo with the integration branch, except this one,
# to that branch: a milestone's, or a task's own (doc-6, Land and promote; Tasks with no milestone).
# Every repo is checked before any moves, and nothing moves while a doc pull request is open here
# (doc-6, Doc updates), or while the branch's head is not released in a repo that releases (doc-6,
# Tasks with no milestone).
# Usage: land-milestone.sh milestone "<Release>: <Deliverable>" true|false
#        land-milestone.sh branch <type>/<what-it-does> true|false
# Needs OWNER, GITHUB_REPOSITORY for this repo, and GH_TOKEN for a token that may push to each main.
# Prints a markdown report.
set -euo pipefail

kind=${1:?milestone or branch}
target=${2:?milestone title or branch}
dry_run=${3:?dry run: true or false}
owner=${OWNER:?OWNER}
backlog=${GITHUB_REPOSITORY:?GITHUB_REPOSITORY}

[[ $dry_run == true || $dry_run == false ]] || { echo "dry run is true or false, not $dry_run" >&2; exit 1; }

case $kind in
  branch)
    [[ $target =~ ^(chore|bug|docs|spike)/[a-z0-9-]+$ ]] || { echo "not a <type>/<what-it-does> branch: $target" >&2; exit 1; }
    branch=$target
    ;;
  milestone)
    branch=$(tr '[:upper:]' '[:lower:]' <<<"$target" | sed 's|: |/|; s| |-|g')
    [[ $branch =~ ^[a-z0-9-]+/[a-z0-9-]+$ && $target == *": "* ]] || { echo "not a milestone title: $target" >&2; exit 1; }
    ;;
  *) echo "milestone or branch, not $kind" >&2; exit 1 ;;
esac

stop() {
  echo
  echo "**Stopped:** $1"
  echo "stopped: $1" >&2
  exit 1
}

short() { echo "${1:0:7}"; }

# Only the repos that release have something to check: an image's tag is the commit it was built from, and
# canja-infra records it; a package's version is tagged on its commit.
released() {
  local repo=$1 head=$2 infra=$owner/canja-infra failed ref values image tagged
  failed="$repo: a GitHub API call failed; the log has its error"
  case $repo in
    canja-api | canja-cellar)
      ref=$(gh api "repos/$infra/git/matching-refs/heads/$branch" -q ".[] | select(.ref == \"refs/heads/$branch\") | .ref") || stop "$failed"
      values=$(gh api -H "Accept: application/vnd.github.raw+json" \
        "repos/$infra/contents/environments/production/$repo/values.yaml?ref=${ref:-main}") || stop "$failed"
      image=$(yq .image.tag <<<"$values") || stop "$repo: could not read its image's tag in canja-infra"
      [[ $image == "$head" ]]
      ;;
    canja-tokens | canja-cli)
      tagged=$(gh api --paginate "repos/$owner/$repo/tags" -q '.[] | select(.name | startswith("v0.0.")) | .commit.sha') || stop "$failed"
      grep -qx "$head" <<<"$tagged"
      ;;
  esac
}

trap 'echo; echo "**Stopped:** a GitHub API call failed; the log has its error"' ERR

repos=$(gh api --paginate "orgs/$owner/repos" \
  -q '.[] | select(.archived | not) | .name | select(startswith("canja-")) | select(endswith("-backlog") | not)' |
  sort | awk '/-infra$/ { last = $0; next } { print } END { if (last) print last }')

open_docs=$(gh pr list -R "$backlog" --state open --limit 200 --json number,headRefName,url \
  -q '.[] | select(.headRefName | startswith("docs/")) | "- \(.url)"')
if [[ -n $open_docs ]]; then
  echo "Doc pull requests still open in ${backlog#*/}; merge or close them first:"
  echo
  echo "$open_docs"
  stop "doc pull requests are open"
fi
running=$(for status in queued in_progress; do
  gh run list -R "$backlog" --workflow task-status.yml --status "$status" --json url -q '.[] | "- \(.url)"'
done)
if [[ -n $running ]]; then
  echo "Task status runs, which open the doc pull requests, are still running; wait for them:"
  echo
  echo "$running"
  stop "task status runs are still running"
fi

if $dry_run; then
  echo "## Land $target (\`$branch\`): dry run, nothing changes"
else
  echo "## Land $target (\`$branch\`)"
fi
echo
echo "| Repo | main | Action |"
echo "|---|---|---|"

moves=()
unreleased=()
found=0
for repo in $repos; do
  to=$(gh api "repos/$owner/$repo/git/matching-refs/heads/$branch" -q ".[] | select(.ref == \"refs/heads/$branch\") | .object.sha")
  if [[ -z $to ]]; then
    echo "| $repo | | skip: no \`$branch\` |"
    continue
  fi
  found=$((found + 1))
  from=$(gh api "repos/$owner/$repo/git/ref/heads/main" -q .object.sha)
  comparison=$(gh api "repos/$owner/$repo/compare/$from...$to" -q '"\(.status) \(.ahead_by)"')
  read -r status ahead <<<"$comparison"
  case $status in
    identical | behind) echo "| $repo | $(short "$from") | skip: main already has \`$branch\` |" ;;
    ahead)
      (( ahead == 1 )) && commits="1 commit" || commits="$ahead commits"
      if ! released "$repo" "$to"; then
        echo "| $repo | $(short "$from") → $(short "$to") | refuse: $(short "$to") is not released |"
        unreleased+=("$repo")
        continue
      fi
      echo "| $repo | $(short "$from") → $(short "$to") | fast-forward, $commits |"
      moves+=("$repo $from $to")
      ;;
    diverged) stop "$repo: main and \`$branch\` have diverged; rebase it onto main first" ;;
    *) stop "$repo: unexpected comparison $status" ;;
  esac
done

# The workflow marks a milestone's deliverable Delivered only when some repo has its branch.
[[ -z ${GITHUB_OUTPUT:-} ]] || echo "found=$found" >>"$GITHUB_OUTPUT"

if (( ${#unreleased[@]} > 0 )); then
  names=$(printf '%s, ' "${unreleased[@]}")
  names=${names%, }
  echo
  echo "\`$branch\`'s head is not released in $names; rebuild it there with the release workflow (doc-6, Rebuilds), then land again."
  stop "\`$branch\` is not released in $names"
fi

if $dry_run; then
  echo
  echo "Dry run: nothing moved."
  exit 0
fi
if (( ${#moves[@]} == 0 )); then
  echo
  echo "Nothing to move."
  exit 0
fi

echo
for move in "${moves[@]}"; do
  read -r repo from to <<<"$move"
  if ! refusal=$(gh api --method PATCH "repos/$owner/$repo/git/refs/heads/main" -f "sha=$to" -F force=false --silent 2>&1); then
    stop "$repo: main did not fast-forward to $(short "$to"): $refusal"
  fi
  echo "- $repo: main moved to $(short "$to")"
done
