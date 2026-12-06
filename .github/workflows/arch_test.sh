#!/bin/sh
# arch.sh's two paths: the universal one, release.yml's default, answers what
# release.yml did before `archs` existed; the arm64 one is held to its formula.
# Run by test.yml; locally: sh .github/workflows/arch_test.sh
# shellcheck disable=SC2016 # the patterns are release.yml's text, not expansions
set -eu
cd "$(dirname "$0")"
failed=0
check() { # check <what> <want> <got>
    if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: want '$2', got '$3'"; failed=1; fi
}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT

# The default is the universal path, its archive named as before.
check "release.yml's default archs" "default: x86_64 arm64" \
    "$(grep -A4 '^      archs:' release.yml | grep -o 'default: .*')"
check "release.yml's verify expects the archs asked" 1 \
    "$(grep -c '\[ "$archs" = "$ARCHS" \]' release.yml)"
check "release.yml names the archive by PLATFORM" 1 \
    "$(grep -c 'archive=$REPO-$VERSION-macos-$PLATFORM.tar.gz' release.yml)"
check "universal: the archive's platform" "PLATFORM=universal" "$(sh arch.sh env 'x86_64 arm64')"
check "arm64: the archive's platform" "PLATFORM=arm64" "$(sh arch.sh env arm64)"

# Formulas: a universal one is taken as it is, with or without depends_on.
printf 'class T < Formula\n  depends_on :macos\nend\n' >"$tmp/plain.rb"
printf 'class T < Formula\n  depends_on arch: :arm64\n  depends_on :macos\nend\n' >"$tmp/arm64.rb"
check "universal takes a formula with no depends_on arch" 0 \
    "$(sh arch.sh formula 'x86_64 arm64' "$tmp/plain.rb" >/dev/null; echo $?)"
check "arm64 takes a formula with depends_on arch: :arm64" 0 \
    "$(sh arch.sh formula arm64 "$tmp/arm64.rb" >/dev/null; echo $?)"
check "arm64 refuses a formula without it" 1 \
    "$(sh arch.sh formula arm64 "$tmp/plain.rb" >/dev/null || echo $?)"
check "an unknown archs is refused" 1 \
    "$(sh arch.sh env x86_64 >/dev/null || echo $?)"
exit $failed
