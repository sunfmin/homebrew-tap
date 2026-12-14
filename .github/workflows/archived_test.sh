#!/bin/sh
# archived.sh: a readable repository's own answer decides, checked or not; an
# unreadable one passes only with checked=true. gh is a stub on PATH.
# Run by test.yml; locally: sh .github/workflows/archived_test.sh
set -eu
cd "$(dirname "$0")"
failed=0
check() { # check <what> <want> <got>
    if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: want '$2', got '$3'"; failed=1; fi
}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
# The stub answers for sunfmin/<repo>: archived, live (public, not archived),
# hidden (private: unreadable).
cat >"$tmp/gh" <<'STUB'
#!/bin/sh
case "$3" in
sunfmin/archived) echo true ;;
sunfmin/live) echo false ;;
*) echo "GraphQL: Could not resolve to a Repository with the name $3" >&2; exit 1 ;;
esac
STUB
chmod +x "$tmp/gh"
run() { PATH="$tmp:$PATH" sh archived.sh "$@" >/dev/null 2>&1 && echo pass || echo refused; }
check "an archived repo passes" pass "$(run archived false)"
check "a live repo is refused" refused "$(run live false)"
check "a live repo is refused though checked" refused "$(run live true)"
check "an unreadable repo is refused unchecked" refused "$(run hidden false)"
check "an unreadable repo passes checked" pass "$(run hidden true)"
check "a bad name is refused" refused "$(run 'a/b' true)"
exit $failed
