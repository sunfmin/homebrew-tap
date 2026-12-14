#!/bin/sh
# retire.sh: disable! goes where Homebrew's order puts it, replaces a
# deprecate!, is kept when there already, and a missing formula is refused.
# Run by test.yml; locally: sh .github/workflows/retire_test.sh
set -eu
cd "$(dirname "$0")"
failed=0
check() { # check <what> <want> <got>
    if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: want '$2', got '$3'"; failed=1; fi
}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
mkdir "$tmp/Formula" "$tmp/Casks"
because="its repository is archived"
printf 'class T < Formula\n  desc "T"\n  version "1"\n\n  depends_on :macos\n\n  def install\n  end\nend\n' >"$tmp/Formula/t.rb"
printf 'class U < Formula\n  desc "U"\n  deprecate! date: "2026-01-01", because: :unmaintained\n\n  def install\n  end\nend\n' >"$tmp/Formula/u.rb"
printf 'cask "v" do\n  desc "V"\n  app "V.app"\nend\n' >"$tmp/Casks/v.rb"

sh retire.sh "$tmp" t 2026-12-14 "$because" >/dev/null
check "disable! goes before depends_on" \
    '  version "1"||  disable! date: "2026-12-14", because: "its repository is archived"||  depends_on :macos' \
    "$(sed -n 3,7p "$tmp/Formula/t.rb" | paste -sd'|' -)"
check "the second retire keeps the first's date" 0 \
    "$(cp "$tmp/Formula/t.rb" "$tmp/before" && sh retire.sh "$tmp" t 2027-01-01 "$because" >/dev/null && diff -q "$tmp/before" "$tmp/Formula/t.rb" >/dev/null; echo $?)"
sh retire.sh "$tmp" u 2026-12-14 "$because" >/dev/null
check "a deprecate! is replaced" "0 1" \
    "$(grep -c deprecate! "$tmp/Formula/u.rb" || true) $(grep -c 'disable! date: "2026-12-14"' "$tmp/Formula/u.rb")"
sh retire.sh "$tmp" v 2026-12-14 "$because" >/dev/null
check "a cask is retired before its app" '  disable! date: "2026-12-14", because: "its repository is archived"' \
    "$(sed -n 3p "$tmp/Casks/v.rb")"
if command -v ruby >/dev/null; then
    check "the formulas still parse" "Syntax OK Syntax OK" \
        "$(ruby -c "$tmp/Formula/t.rb") $(ruby -c "$tmp/Formula/u.rb")"
fi
check "a missing formula is refused" 1 "$(sh retire.sh "$tmp" w 2026-12-14 "$because" 2>/dev/null || echo $?)"
check "a reason with a quote is refused" 2 "$(sh retire.sh "$tmp" t 2026-12-14 'a "b"' 2>/dev/null || echo $?)"
check "a name with a slash is refused" 2 "$(sh retire.sh "$tmp" ../t 2026-12-14 "$because" 2>/dev/null || echo $?)"
exit $failed
