#!/bin/sh
# Render a Cask from the final, stapled archive. Only advance the version.
set -eu
template=$1 archive=$2 url=$3 version=$4 current=$5
if [ -f "$current" ]; then
    old=$(awk -F'"' '/^  version / {print $2; exit}' "$current")
    if [ -z "$old" ] || [ "$old" = "$version" ] || [ "$(printf '%s\n' "$old" "$version" | sort -V | tail -1)" != "$version" ]; then
        echo "Refusing to replace $current $old with $version" >&2
        exit 1
    fi
fi
grep -Fxq "  version \"$version\"" "$template"
grep -Fxq '  url "@URL@"' "$template"
grep -Fxq '  sha256 "@SHA256@"' "$template"
sha=$(shasum -a 256 "$archive")
sed -e "s|@URL@|$url|" -e "s|@SHA256@|${sha%% *}|" "$template"
