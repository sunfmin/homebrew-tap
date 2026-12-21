#!/bin/sh
# A rerun must not replace a released ZIP or wind the tap back.
set -eu
cd "$(dirname "$0")"
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cat >"$tmp/template" <<'RUBY'
cask "adminpilot" do
  version "0.1.10"
  sha256 "@SHA256@"
  url "@URL@"
end
RUBY
printf 'stapled archive' >"$tmp/archive.zip"
url=https://example.org/archive.zip
render() { sh cask.sh "$tmp/template" "$tmp/archive.zip" "$url" "$1" "$tmp/current"; }
reject() { if render "$1" >/dev/null 2>&1; then echo "accepted $1" >&2; exit 1; fi; }
render 0.1.10 >"$tmp/first"
grep -Fx "  sha256 \"$(shasum -a 256 "$tmp/archive.zip" | cut -d' ' -f1)\"" "$tmp/first"
grep -Fx "  url \"$url\"" "$tmp/first"
reject 0.1.9
cp "$tmp/first" "$tmp/current"
reject 0.1.10
sed 's/0.1.10/0.1.11/' "$tmp/first" >"$tmp/current"
reject 0.1.10
sed 's/0.1.10/0.1.9/' "$tmp/first" >"$tmp/current"
render 0.1.10 >"$tmp/next"
cmp "$tmp/first" "$tmp/next"
cp "$tmp/first" "$tmp/template"
reject 0.1.10
