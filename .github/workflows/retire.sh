#!/bin/sh
# Retires a tool from the tap: its formula (or cask) stays, so whoever installed
# it is told why, and a reader of the tap (rolesmith) sees it offline, but
# Homebrew installs it no more.
#
#   retire.sh <tap> <name> <YYYY-MM-DD> <because>
#       writes `disable! date: "<date>", because: "<because>"` into
#       <tap>/Formula/<name>.rb (or <tap>/Casks/<name>.rb), where Homebrew's
#       order puts it: before the first depends_on, on_*, def or other stanza
#       that follows it, replacing a disable! or deprecate! it holds. One
#       already disabled for <because> is left as it is, its date kept.
#
# retire.yml runs it, then readme.sh, and pushes. retire_test.sh tests it.
set -eu

[ $# -eq 4 ] || {
    echo "usage: retire.sh <tap> <name> <YYYY-MM-DD> <because>" >&2
    exit 2
}
tap=$1 name=$2 date=$3 because=$4
printf '%s' "$name" | grep -Eqx '[a-z0-9][a-z0-9@.+-]*' || {
    echo "retire: '$name' is not a formula's name" >&2
    exit 2
}
printf '%s' "$date" | grep -Eqx '[0-9]{4}-[0-9]{2}-[0-9]{2}' || {
    echo "retire: '$date' is not YYYY-MM-DD" >&2
    exit 2
}
case "$because" in *\"* | *\\*)
    echo "retire: the reason holds a quote or a backslash" >&2
    exit 2
    ;;
esac

file=$tap/Formula/$name.rb
[ -f "$file" ] || file=$tap/Casks/$name.rb
[ -f "$file" ] || {
    echo "retire: the tap has no Formula/$name.rb or Casks/$name.rb" >&2
    exit 1
}
if grep -qF "disable! " "$file" && grep -qF "because: \"$because\"" "$file"; then
    echo "retire: $file is disabled already: $because"
    exit 0
fi

line="  disable! date: \"$date\", because: \"$because\""
tmp=$file.retire
grep -v '^[[:space:]]*\(disable\|deprecate\)!' "$file" | awk -v line="$line" '
    !done && /^  (depends_on|uses_from_macos|on_[a-z0-9_]+|conflicts_with|def|resource|patch|test|app|binary|pkg|zap|caveats|postflight|preflight|uninstall)[ (]/ { print line; print ""; done = 1 }
    !done && /^end/ { print line; done = 1 }
    { print }
' >"$tmp"
mv "$tmp" "$file"
echo "retire: $file: disable! because \"$because\""
