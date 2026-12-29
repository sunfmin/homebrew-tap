#!/bin/sh
# signer.sh against a stub gh and git: what it says and does for each way a
# signer's run can end, and what it refuses of what came back.
# Run by test.yml; locally: sh .github/workflows/signer_test.sh
set -eu
here=$(cd "$(dirname "$0")" && pwd)
failed=0
check() { # check <what> <want> <got>
    if [ "$2" = "$3" ]; then echo "ok   $1"; else echo "FAIL $1: want '$2', got '$3'"; failed=1; fi
}
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
mkdir bin
export PATH="$tmp/bin:$PATH" SIGNER_TOKEN=secret-token SIGNER_POLL_SECONDS=0

# The stub signer: `states` holds what its run answers, one poll a line, the
# last for good; `busy` the jobs at work; `refuse` a refusal of every call.
cat >bin/gh <<'STUB'
#!/bin/sh
set -eu
[ "$GH_TOKEN" = secret-token ] || exit 9
echo "$*" >>calls
if [ -s refuse ]; then cat refuse >&2; exit 1; fi
case "$*" in
*/dispatches*) echo 77 ;;
*/runs/77/jobs*) cat busy ;;
*/runs/77/cancel*) ;;
*/runs/77*)
    head -1 states
    [ "$(wc -l <states)" -eq 1 ] || { sed 1d states >rest; mv rest states; }
    ;;
'run download 77 '*) mkdir -p "$9"; echo artifact >"$9/SOURCE" ;;
*) exit 9 ;;
esac
STUB
cat >bin/git <<'STUB'
#!/bin/sh
case "$1 $2" in "ls-remote https://github.com/sunfmin/"*) ;; *) exit 9 ;; esac
cat remote
STUB
chmod +x bin/gh bin/git

run() { # run <words>...: signer.sh's exit code, its words in ./said
    if "$here/signer.sh" "$@" >said 2>&1; then echo 0; else echo $?; fi
}
fresh() { rm -rf work calls refuse; printf '%s\n' "$@" >states; echo 1 >busy; }
calls() { grep -c "$1" calls || true; }
says() { if grep -qF "$1" said; then echo yes; else echo "no: $(cat said)"; fi; }
url=https://github.com/sunfmin/tap-signer/actions/runs/77

fresh 'queued ' 'in_progress ' 'completed success'
check "sign: a run that succeeds" 0 "$(run sign demo v1.2.3 arm64 work)"
check "sign: its artifact is here" artifact "$(cat work/signed/SOURCE)"
check "sign: the request" 1 "$(calls 'ref=main -F return_run_details=true -f inputs\[repo\]=demo -f inputs\[tag\]=v1.2.3 -f inputs\[archs\]=arm64')"
check "stop: leaves an ended run" "0 0" "$(run stop work) $(calls cancel)"

fresh 'completed failure'
check "sign: a run that fails" 1 "$(run sign demo v1.2.3 arm64 work)"
check "sign: says so with the link" yes "$(says "ended with 'failure', nothing is published: $url")"
check "sign: downloads nothing of it" 0 "$(calls download)"

fresh 'queued '
echo 0 >busy
export SIGNER_START_SECONDS=0
check "sign: a run no machine takes" 1 "$(run sign demo v1.2.3 arm64 work)"
check "sign: says no machine took it" yes "$(says "no machine took the signer's run")"
check "stop: cancels it" "0 1" "$(run stop work) $(calls 'runs/77/cancel')"
echo 1 >busy
: >calls
check "stop: leaves a run at work" "0 0" "$(run stop work) $(calls cancel)"

fresh 'in_progress '
SIGNER_WAIT_SECONDS=0
export SIGNER_WAIT_SECONDS
check "sign: a run at work past the limit" 1 "$(run sign demo v1.2.3 arm64 work)"
check "sign: says it has not ended" yes "$(says "has not ended after")"
unset SIGNER_START_SECONDS SIGNER_WAIT_SECONDS

fresh
echo 'gh: Bad credentials (HTTP 401)' >refuse
check "sign: a refused token" 1 "$(run sign demo v1.2.3 arm64 work)"
check "sign: says how to renew it" yes "$(says 'gh secret set SIGNER_TOKEN')"
check "sign: asks once" 1 "$(calls dispatches)"
check "stop: nothing began" 0 "$(run stop work)"
echo 'gh: API rate limit exceeded (HTTP 403)' >refuse
: >calls
check "sign: a rate limit" "1 3" "$(run sign demo v1.2.3 arm64 work) $(calls dispatches)"
check "sign: is not the token's fault" yes "$(says 'GitHub did not take the request')"
SIGNER_TOKEN=
check "sign: no token" 1 "$(run sign demo v1.2.3 arm64 work)"
check "sign: says there is none" yes "$(says 'there is no SIGNER_TOKEN secret')"

# What came back. `pack` makes it whole; each case spoils one thing.
head=0123456789012345678901234567890123456789
printf 'aaaa\trefs/tags/v1.2.3\n%s\trefs/tags/v1.2.3^{}\n' "$head" >remote
mkdir bins
ruby "$here/macho_fixture.rb" bins/universal x86_64,arm64
ruby "$here/macho_fixture.rb" bins/arm64 arm64
ruby "$here/macho_fixture.rb" bins/other arm64 AAAAAAAAAA
ruby "$here/macho_fixture.rb" bins/soft arm64 HL27PWAKDF 0
cp bins/arm64 bins/changed
printf x | dd of=bins/changed bs=1 seek=5000 conv=notrunc 2>/dev/null
echo text >bins/text
pack() { # pack <binary> [<platform>]
    rm -rf work
    mkdir -p work/signed in
    cp "bins/$1" in/demo
    tar -czf "work/signed/demo-1.2.3-macos-${2:-arm64}.tar.gz" -C in demo
    echo "$head" >work/signed/SOURCE
    printf 'class Demo < Formula\n  url "@URL@"\n  sha256 "@SHA256@"\n  depends_on arch: :arm64\nend\n' >work/signed/demo.rb
}
refuses() { # refuses <what> <words>
    check "check: refuses $1" "1 yes" "$(run check demo v1.2.3 arm64 work) $(says "$2")"
}
pack arm64
check "check: an arm64 archive" "0 demo-1.2.3-macos-arm64.tar.gz" "$(run check demo v1.2.3 arm64 work) $(tail -1 said)"
check "check: its files are out" 0 "$(cmp work/files/demo bins/arm64 >&2; echo $?)"
pack universal universal
check "check: a universal archive" "0 demo-1.2.3-macos-universal.tar.gz" "$(run check demo v1.2.3 'x86_64 arm64' work) $(tail -1 said)"
pack arm64 universal
refuses "an archive of another name" 'sent no demo-1.2.3-macos-arm64.tar.gz'
pack arm64
echo 9999 >work/signed/SOURCE
refuses "another commit" "but v1.2.3 of sunfmin/demo is $head now"
pack arm64
sed 's/@SHA256@/0/' work/signed/demo.rb >filled && mv filled work/signed/demo.rb
refuses "a formula filled in already" 'has no url "@URL@" and sha256 "@SHA256@"'
pack universal
refuses "other architectures" "holds 'x86_64 arm64', not 'arm64'"
pack other
refuses "another team" 'not by Developer ID team HL27PWAKDF'
pack soft
refuses "no hardened runtime" 'has no hardened runtime'
pack changed
refuses "a file changed after signing" 'was changed after it was signed'
pack text
refuses "a file that is no program" 'is not a Mach-O file'
pack arm64
mkdir -p in/sub && cp bins/arm64 in/sub/demo
tar -czf work/signed/demo-1.2.3-macos-arm64.tar.gz -C in sub/demo
refuses "a file below the root" 'holds files below its root'
ln -sf /etc/passwd in/link
tar -czf work/signed/demo-1.2.3-macos-arm64.tar.gz -C in link
refuses "a link" 'holds something other than files'

# AdminPilot: an app, zipped, with its ticket.
mkdir -p in/AdminPilot.app/Contents/MacOS
cp bins/universal in/AdminPilot.app/Contents/MacOS/AdminPilot
app() { # app <ticket>: signer.sh's verdict on the app, its ticket <ticket>
    pack arm64
    mv work/signed/demo.rb work/signed/adminpilot.rb
    printf '%s' "$1" >in/AdminPilot.app/Contents/CodeResources
    (cd in && zip -qr ../work/signed/adminpilot-1.2.3-macos-universal.zip AdminPilot.app)
    run check adminpilot v1.2.3 'x86_64 arm64' work
}
check "check: AdminPilot's zip" "0 adminpilot-1.2.3-macos-universal.zip" "$(app ticket) $(tail -1 said)"
check "check: refuses an app without its ticket" "1 yes" "$(app '') $(says 'no notarization ticket stapled')"
exit $failed
