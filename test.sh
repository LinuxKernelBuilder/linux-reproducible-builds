#!/usr/bin/env bash
set -euo pipefail
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
printf 'int main(void){return 0;}\n' > "$tmp/main.c"
./run.sh "$tmp" binary cc -O2 main.c -o binary
if ./run.sh "$tmp" binary sh -c 'pwd > binary'; then exit 1; fi

if [[ -d package-builder ]]; then
  mkdir -p "$tmp/pkg/DEBIAN" "$tmp/pkg/usr/bin"
  cat > "$tmp/pkg/DEBIAN/control" <<'EOF'
Package: reproducibility-probe
Version: 1
Architecture: amd64
Maintainer: LinuxKernelBuilder <build@example.invalid>
Description: Rebuild comparison input
EOF
  install -m755 /bin/true "$tmp/pkg/usr/bin/repro-probe"
  ./run.sh "$tmp" result.deb "$PWD/package-builder/run.sh" pkg result.deb
fi
