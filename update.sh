#!/bin/sh
# Puts a published release of Moat into the formulas, after checking the maintainer's signature:
#   ./update.sh 0.4.0
set -eu

[ $# = 1 ] || { echo "usage: update.sh VERSION" >&2; exit 1; }
version=$1
cd "$(dirname "$0")"
url=https://github.com/moatvm/moat/releases/download/v$version
work=$(mktemp -d)
trap 'rm -rf "$work"' EXIT

for name in SHA256SUMS SHA256SUMS.sig; do curl -fsSL -o "$work/$name" "$url/$name"; done
ssh-keygen -Y verify -f allowed_signers -I releases@moatvm.dev -n moat-release -s "$work/SHA256SUMS.sig" \
  < "$work/SHA256SUMS"

# Both are made before the first is changed: they have to be of the same version.
for name in moat moat-web; do
  file=$name-$version-macos-aarch64.tar.gz
  sum=$(awk -v file="$file" '$2 == file { print $1 }' "$work/SHA256SUMS")
  [ "${#sum}" = 64 ] || { echo "update.sh: SHA256SUMS does not have $file" >&2; exit 1; }
  sed -e "s|^  url \".*\"|  url \"$url/$file\"|" -e "s|^  sha256 \".*\"|  sha256 \"$sum\"|" \
    "Formula/$name.rb" > "$work/$name.rb"
done
for name in moat moat-web; do cat "$work/$name.rb" > "Formula/$name.rb"; done
git --no-pager diff -- Formula
