#!/bin/sh
# archived.sh <name> <checked>: the default reason, "its repository is
# archived", is allowed only when sunfmin/<name> is archived. Where the run's
# token can read the repository, its own answer decides, whatever <checked>
# says. Where it cannot (a private repository: the tap's GITHUB_TOKEN reads no
# other private repo), <checked>=true is the dispatcher's word that it has seen
# the repository archived (gh repo view sunfmin/<name> --json isArchived).
# Run by retire.yml; tested by archived_test.sh.
set -eu
name=$1
checked=${2:-false}
printf '%s' "$name" | grep -Eqx '[a-z0-9][a-z0-9-]*' || {
    echo "::error::'$name' is not a repo name"
    exit 1
}
if archived=$(gh repo view "sunfmin/$name" --json isArchived --jq .isArchived 2>&1); then
    [ "$archived" = true ] || {
        echo "::error::sunfmin/$name is not archived ($archived)"
        exit 1
    }
    echo "sunfmin/$name is archived"
elif [ "$checked" = true ]; then
    echo "::warning::this run cannot read sunfmin/$name ($archived); the dispatcher has seen it archived (checked=true)"
else
    echo "::error::this run cannot read sunfmin/$name ($archived). If it is private, see it archived yourself (gh repo view sunfmin/$name --json isArchived) and dispatch again with -f checked=true"
    exit 1
fi
