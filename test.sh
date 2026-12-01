#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
printf 'int main(void){return 0;}\n' > "$tmp/main.c"
./run.sh "$tmp" binary cc -O2 main.c -o binary
if ./run.sh "$tmp" binary sh -c 'pwd > binary'; then exit 1; fi
