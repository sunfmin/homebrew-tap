#!/bin/sh
# The tap's side of sunfmin/tap-signer, the private repository whose own Mac
# builds, signs and notarizes a release (README.md here is the contract).
# Run by release.yml; tested by signer_test.sh.
#
#   signer.sh sign <repo> <tag> <archs> <dir>
#       dispatches the signer's sign.yml, waits for its run and leaves its
#       artifact in <dir>/signed
#   signer.sh stop <dir>
#       cancels the run `sign` began in <dir> if no machine has taken it, so
#       that it does not sign later for nobody. For every way `sign` can end
#   signer.sh check <repo> <tag> <archs> <dir>
#       checks what came back: the archive's name and what it holds
#       (macho.rb), the formula and the commit. Leaves the files the archive
#       holds in <dir>/files and prints the archive's name. Needs no token
#
# `sign` and `stop` need SIGNER_TOKEN. A run no machine has taken is given up
# after SIGNER_START_SECONDS, any run after SIGNER_WAIT_SECONDS: one Mac signs
# a whole night's releases in turn, and sendoff waits an hour for a run.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
signer=sunfmin/tap-signer

fail() {
    echo "::error::$1" >&2
    exit 1
}

usage() {
    echo "usage: signer.sh sign|check <repo> <tag> <archs> <dir> | stop <dir>" >&2
    exit 2
}

ask() { # ask <gh's words>...: gh as the signer's token, its complaint in $dir/refusal
    GH_TOKEN=$SIGNER_TOKEN gh "$@" 2>"$dir/refusal"
}

renew="make a fine-grained token for $signer alone with Actions read and write, and store it with: gh secret set SIGNER_TOKEN -R sunfmin/homebrew-tap (.github/workflows/README.md, 'The signer's token')"

need_token() {
    [ -n "${SIGNER_TOKEN:-}" ] || fail "there is no SIGNER_TOKEN secret, so $signer cannot be asked to sign: $renew"
}

# A refusal that asking again cannot change ends the run with its remedy.
# GitHub hides a private repository from a token without access: 404.
refused() {
    ! grep -qi 'rate limit' "$dir/refusal" || return 0
    if grep -Eq 'HTTP 40[134]' "$dir/refusal"; then
        fail "GitHub refused SIGNER_TOKEN at $signer ($(head -1 "$dir/refusal")). It has expired, was revoked or lacks a permission: $renew"
    elif grep -q 'HTTP 422' "$dir/refusal"; then
        fail "$signer did not take the request: $(head -1 "$dir/refusal")"
    fi
}

dispatch() {
    for try in 1 2 3; do
        if ask api -X POST "repos/$signer/actions/workflows/sign.yml/dispatches" \
            -f ref=main -F return_run_details=true \
            -f "inputs[repo]=$repo" -f "inputs[tag]=$tag" -f "inputs[archs]=$archs" \
            --jq .workflow_run_id >"$dir/run"; then
            grep -Eqx '[0-9]+' "$dir/run" || fail "$signer took the request but named no run: look at https://github.com/$signer/actions"
            return 0
        fi
        : >"$dir/run"
        refused
        sleep $((try * ${SIGNER_POLL_SECONDS:-5}))
    done
    fail "GitHub did not take the request to $signer: $(head -1 "$dir/refusal")"
}

# Whether a machine is at work on the run. No answer counts as yes: what may
# be signing is not cancelled.
at_work() {
    busy=$(ask api "repos/$signer/actions/runs/$1/jobs" \
        --jq '[.jobs[] | select(.status == "in_progress")] | length') || return 0
    [ "$busy" != 0 ]
}

# Reads count against the one allowance GitHub gives the token's owner, which
# sendoff uses too, so a long wait asks once a minute.
pause() {
    if [ "$1" -lt 300 ]; then sleep "${SIGNER_POLL_SECONDS:-15}"; else sleep "${SIGNER_POLL_SECONDS:-60}"; fi
}

wait_for() {
    run=$1 url=https://github.com/$signer/actions/runs/$1
    began=$(date +%s) said='' taken=''
    echo "the signer's run: $url"
    while :; do
        waited=$(($(date +%s) - began))
        if state=$(ask api "repos/$signer/actions/runs/$run" --jq '.status + " " + (.conclusion // "")'); then
            case $state in
            'completed success')
                echo "signed after ${waited}s"
                return 0
                ;;
            completed*) fail "the signer's run ended with '${state#completed }', nothing is published: $url" ;;
            esac
            [ "$state" = "$said" ] || echo "${state% } after ${waited}s"
            said=$state
        else
            refused
        fi
        if [ -z "$taken" ] && [ "$waited" -ge "${SIGNER_START_SECONDS:-2400}" ]; then
            at_work "$run" || fail "no machine took the signer's run in ${waited}s, nothing is published. Is the signer's Mac on, and its runner? $url"
            taken=1
        fi
        [ "$waited" -lt "${SIGNER_WAIT_SECONDS:-3000}" ] ||
            fail "the signer's run has not ended after ${waited}s, nothing is published. See what it is doing, then run this again: $url"
        pause "$waited"
    done
}

sign() {
    need_token
    mkdir -p "$dir"
    dispatch
    run=$(cat "$dir/run")
    wait_for "$run"
    rm -rf "$dir/signed"
    for try in 1 2 3; do
        ! ask run download "$run" -R "$signer" -n signed -D "$dir/signed" || return 0
        rm -rf "$dir/signed"
        sleep $((try * ${SIGNER_POLL_SECONDS:-5}))
    done
    fail "cannot download the artifact 'signed' ($(head -1 "$dir/refusal")): $url"
}

stop() {
    [ -s "$dir/run" ] || return 0
    need_token
    run=$(cat "$dir/run")
    url=https://github.com/$signer/actions/runs/$run
    state=$(ask api "repos/$signer/actions/runs/$run" --jq .status) || state=unknown
    if [ "$state" = completed ]; then
        return 0
    elif at_work "$run"; then
        echo "::warning::the signer's run is $state and may be at work, so it is left to end: $url"
    elif ask api -X POST "repos/$signer/actions/runs/$run/cancel" >/dev/null; then
        echo "cancelled the signer's run, which no machine had taken: $url"
    else
        echo "::warning::could not cancel the signer's run ($(head -1 "$dir/refusal")): cancel it at $url"
    fi
}

check_files() {
    # Plain files at the root alone: nothing here unpacks outside its directory.
    tar -tvzf "$signed/$archive" >"$dir/listing" || fail "$archive is not a tar.gz"
    [ -s "$dir/listing" ] || fail "$archive is empty"
    ! grep -v '^-' "$dir/listing" >&2 || fail "$archive holds something other than files"
    ! tar -tzf "$signed/$archive" | grep '/' >&2 || fail "$archive holds files below its root"
    tar -xzf "$signed/$archive" -C "$dir/files"
    find "$dir/files" -type f -exec ruby "$here/macho.rb" "$archs" {} + >&2 || exit 1
}

# AdminPilot is an app in a zip, its notarization ticket stapled inside.
check_app() {
    unzip -q "$signed/$archive" -d "$dir/files" || fail "$archive is not a zip"
    app=$dir/files/AdminPilot.app/Contents
    [ -f "$app/MacOS/AdminPilot" ] || fail "$archive holds no AdminPilot.app"
    [ -s "$app/CodeResources" ] || fail "AdminPilot.app has no notarization ticket stapled"
    ruby "$here/macho.rb" "$archs" "$app/MacOS/AdminPilot" >&2 || exit 1
}

check() {
    signed=$dir/signed
    platform=$("$here/arch.sh" env "$archs") || fail "archs '$archs' is unknown"
    archive=$repo-${tag#v}-macos-${platform#PLATFORM=}.tar.gz
    [ "$repo" != adminpilot ] || archive=${archive%.tar.gz}.zip
    for f in "$archive" "$repo.rb" SOURCE; do
        [ -f "$signed/$f" ] || fail "the signer sent no $f, but: $(ls "$signed")"
    done

    # An annotated tag's commit is its peeled line, which comes last.
    now=$(git ls-remote "https://github.com/sunfmin/$repo" "refs/tags/$tag" "refs/tags/$tag^{}" | tail -1 | cut -f1)
    [ -n "$now" ] || fail "sunfmin/$repo has no tag $tag now"
    [ "$(cat "$signed/SOURCE")" = "$now" ] || fail "the signer built $(cat "$signed/SOURCE"), but $tag of sunfmin/$repo is $now now"

    { grep -qF '"@URL@"' "$signed/$repo.rb" && grep -qF '"@SHA256@"' "$signed/$repo.rb"; } ||
        fail "$repo.rb has no url \"@URL@\" and sha256 \"@SHA256@\""
    "$here/arch.sh" formula "$archs" "$signed/$repo.rb" >&2 || exit 1
    sh "$here/agent-when.sh" "$signed/$repo.rb" >&2 || exit 1

    rm -rf "$dir/files"
    mkdir "$dir/files"
    if [ "$repo" = adminpilot ]; then
        check_app
    else
        check_files
    fi
    echo "$archive"
}

command=${1:-}
case "$command $#" in
'sign 5' | 'check 5')
    repo=$2 tag=$3 archs=$4 dir=$5
    "$command"
    ;;
'stop 2')
    dir=$2
    stop
    ;;
*) usage ;;
esac
