#!/usr/bin/env bash
# Prints a task's id under the prefix this repo's tasks have now, whichever of the two it is given with:
# lume is becoming Canja, and a task keeps its number (doc-6, While lume becomes Canja).
# Usage: task-id.sh LUME-<n>|CANJA-<n>
set -euo pipefail

id=${1:?task id}
[[ $id =~ ^(LUME|CANJA)-(0|[1-9][0-9]*)$ ]] || { echo "not a task id: $id" >&2; exit 1; }
number=${BASH_REMATCH[2]}

config="$(dirname "$0")/../backlog/config.yml"
prefix=$(sed -n 's/^task_prefix: "\(.*\)"$/\1/p' "$config")
[[ -n $prefix ]] || { echo "no task_prefix in $config" >&2; exit 1; }
echo "$prefix-$number"
