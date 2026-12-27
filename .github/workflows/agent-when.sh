#!/bin/sh
# agent-when.sh <formula>...: every agent of the owner reads each formula's
# `# agent-when:` line on every session (rolesmith lists them), so one is at most
# 150 characters and begins "Use when". A disabled or deprecated formula, which
# is not listed, and one without the line pass. Every fault is told, not only the
# first. Run by release.yml on the formula a tool built and by test.yml on all;
# tested by agent-when_test.sh. The sentence's home is the tool's
# skills/<tool>/SKILL.md: shorten it there.
set -eu
max=150 bad=0
for f in "$@"; do
    ! grep -Eq '^ *(disable|deprecate)!' "$f" || continue
    when=$(sed -n 's/^ *# agent-when: *//p' "$f" | head -1)
    [ -n "$when" ] || continue
    # Characters, not bytes, whatever the runner's locale: UTF-8's continuation bytes are not counted.
    n=$(printf '%s' "$when" | LC_ALL=C tr -d '\200-\277' | LC_ALL=C wc -c | tr -d ' ')
    [ "$n" -le "$max" ] || { echo "::error::$f: agent-when is $n characters, more than $max: shorten the description in the tool's SKILL.md"; bad=1; }
    case $when in "Use when "*) ;; *) echo "::error::$f: agent-when does not begin with 'Use when '"; bad=1 ;; esac
done
exit $bad
