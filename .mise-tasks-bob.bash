#!/usr/bin/env bash
set -- __MISE_TASKS_BOB_BASH "$@"; eval "shift; \${$1-false} || ! $1=true" && return # shpp:source_guard

pushd "${BASH_SOURCE[0]%[/\\]*}" &>/dev/null || pushd . >/dev/null
. ./.lib/utils.sh
popd >/dev/null || exit

# Update original Bob cmd source.
task_bob__update() {
  libsync pull bob
}

# Show Bob cmd diff.
task_bob__diff() {
  diff -uNr ./.bob/gen/bobgen-sql/ ./cmd/bobgen-sql/
}

# Update Bob cmd diff.
task_bob__diff__update() {
  task_bob__diff >./.diffs/bobgen-sql.diff || :
}

# Apply Bob cmd diff to the original source.
task_bob__diff__apply() {
  cp -R ./.bob/gen/bobgen-sql/. ./cmd/bobgen-sql/
  patch -p0 <./.diffs/bobgen-sql.diff
}
