#!/usr/bin/env bash
# Render Formula/<formula>.rb from tools/cairn.rb.tmpl and a goreleaser checksums.txt.
#
# Usage: tools/bump-formula.sh <version> <checksums.txt> [cairn|cairn-dev]
#   version: no leading "v", matching goreleaser's {{.Version}}.
#   cairn (default):  stable releases only, X.Y.Z.
#   cairn-dev:        development builds only, X.Y.Z-devN.
# The two formulas install the same binary, so each conflicts with the other.
#
# Only renders and syntax-checks; the caller (cairn's release workflow) commits and
# pushes.
set -euo pipefail

usage() { echo "usage: $0 <version> <checksums.txt> [cairn|cairn-dev]" >&2; exit 2; }
[ $# -eq 2 ] || [ $# -eq 3 ] || usage
version=$1
sums=$2
formula=${3:-cairn}
here=$(cd "$(dirname "$0")" && pwd)
tmpl="$here/cairn.rb.tmpl"
out="$here/../Formula/$formula.rb"

case "$formula" in
  cairn)
    [[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]] || {
      echo "refusing version '$version' for cairn: need stable X.Y.Z (no leading v, no pre-release)" >&2; exit 1; }
    class=Cairn other=cairn-dev desc_suffix=""
    ;;
  cairn-dev)
    [[ $version =~ ^[0-9]+\.[0-9]+\.[0-9]+-dev[0-9]+$ ]] || {
      echo "refusing version '$version' for cairn-dev: need X.Y.Z-devN (no leading v)" >&2; exit 1; }
    class=CairnDev other=cairn desc_suffix=" (development builds)"
    ;;
  *) usage ;;
esac
[ -f "$sums" ] || { echo "no such checksums file: $sums" >&2; exit 1; }

sha_for() {
  local name="cairn_${version}_$1.tar.gz" sha
  sha=$(awk -v n="$name" '$2 == n || $2 == "*"n { print $1 }' "$sums")
  [[ $sha =~ ^[0-9a-f]{64}$ ]] || { echo "missing or bad sha256 for $name in $sums" >&2; exit 1; }
  echo "$sha"
}

da=$(sha_for darwin_arm64)
di=$(sha_for darwin_amd64)
la=$(sha_for linux_arm64)
li=$(sha_for linux_amd64)

tmp=$(mktemp)
sed -e "s/@VERSION@/$version/g" -e "s/@CLASS@/$class/" -e "s/@CONFLICTS@/$other/" \
    -e "s/@DESC_SUFFIX@/$desc_suffix/" \
    -e "s/@SHA_DARWIN_ARM64@/$da/" -e "s/@SHA_DARWIN_AMD64@/$di/" \
    -e "s/@SHA_LINUX_ARM64@/$la/"  -e "s/@SHA_LINUX_AMD64@/$li/" \
    "$tmpl" > "$tmp"

if grep -q '@[A-Z_0-9]*@' "$tmp"; then
  echo "unfilled placeholder left in rendered formula" >&2; rm -f "$tmp"; exit 1
fi
ruby -c "$tmp" >/dev/null
mkdir -p "$(dirname "$out")"
mv "$tmp" "$out"
chmod 0644 "$out"
echo "rendered Formula/$formula.rb for $version"
