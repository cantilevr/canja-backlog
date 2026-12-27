#!/usr/bin/env bash
# The task-status event a pull_request event gives (doc-6, Task status).
# Usage: task-event.sh <repo> <head branch> <base branch> <action> <draft> <merged>
# Prints "<LUME|CANJA>-<n> <stage>", the prefix as in the branch's name, or nothing when the pull
# request is not a task's or the action is no stage.
set -euo pipefail

repo=${1:?repo}
head=${2:?head branch}
base=${3:?base branch}
action=${4:?action}
draft=${5:?draft}
merged=${6:?merged}

[[ $head =~ ^(lume|canja)-([1-9][0-9]*)/. ]] || exit 0
task="$(tr '[:lower:]' '[:upper:]' <<<"${BASH_REMATCH[1]}")-${BASH_REMATCH[2]}"

# A task's pull request goes into its integration branch, any base but main; this repo's go into main.
if [[ $repo == lume-backlog || $repo == canja-backlog ]]; then
  [[ $base == main ]] || exit 0
else
  [[ $base != main ]] || exit 0
fi

case $action in
  opened) [[ $draft == true ]] && stage=started || stage=ready ;;
  ready_for_review) stage=ready ;;
  closed) [[ $merged == true ]] && stage=merged || exit 0 ;;
  *) exit 0 ;;
esac

echo "$task $stage"
