#!/usr/bin/env bash
set -euo pipefail
source=$(realpath "${1:?source directory}")
artifact=${2:?relative output path}
shift 2
[[ $# -gt 0 && $artifact != /* && /$artifact/ != */../* ]]
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
export SOURCE_DATE_EPOCH=${SOURCE_DATE_EPOCH:-1} TZ=UTC LC_ALL=C
for tree in first second-longer-path; do
  cp -a "$source" "$tmp/$tree"
  (cd "$tmp/$tree" && test ! -e "$artifact" && "$@" && test -f "$artifact" && sha256sum -- "$artifact")
done
cmp "$tmp/first/$artifact" "$tmp/second-longer-path/$artifact"
