#!/bin/sh
# agent-when.sh: the limit counts characters, holds at its edge, and skips what is not listed.
# Run by test.yml; locally: sh .github/workflows/agent-when_test.sh
set -eu
cd "$(dirname "$0")"
failed=0
check() { # check <what> <want> <got>
    if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: want '$2', got '$3'"; failed=1; fi
}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
fill() { awk -v n="$1" -v c="$2" 'BEGIN { while (n-- > 0) printf "%s", c }'; }
formula() { printf 'class A < Formula\n  # audience: agent\n%s  desc "A"\nend\n' "$1" >"$tmp/$2.rb"; }
run() { sh agent-when.sh "$@" >/dev/null 2>&1 && echo 0 || echo 1; }
formula "  # agent-when: Use when $(fill 141 a)
" edge
formula "  # agent-when: Use when $(fill 142 a)
" over
formula "  # agent-when: Use when $(fill 141 测)
" chinese
formula "  # agent-when: Reach for it
" words
formula "" none
formula "  # agent-when: Use when $(fill 300 a)
  disable! date: \"2026-12-27\", because: \"its repository is archived\"
" disabled
check "150 characters pass" 0 "$(run "$tmp/edge.rb")"
check "151 are refused" 1 "$(run "$tmp/over.rb")"
check "150 Chinese characters pass" 0 "$(run "$tmp/chinese.rb")"
check "another beginning is refused" 1 "$(run "$tmp/words.rb")"
check "no line passes" 0 "$(run "$tmp/none.rb")"
check "a disabled formula passes" 0 "$(run "$tmp/disabled.rb")"
check "a fault after a good one is seen" 1 "$(run "$tmp/edge.rb" "$tmp/over.rb")"
exit $failed
