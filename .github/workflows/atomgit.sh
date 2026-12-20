#!/bin/sh
# The AtomGit mirror (atomgit.com/sunfminag) of one version of a tool, so it
# reaches users in China with no proxy. release.yml's `atomgit` job runs
# `mirror` after the tool's release here. A tool is mirrored when
# sunfminag/homebrew-tap holds Formula/<repo>.rb; that formula is the one
# record of the version the mirror serves (install.sh there reads it from the
# tap's `latest` release).
#
#   atomgit.sh mirror <repo> <vX.Y.Z> <tap-checkout> <tool-checkout>
#       1. pushes the tool's tag and main to sunfminag/<repo>;
#       2. makes sunfminag/<repo>'s release <vX.Y.Z> hold this tap's release
#          <repo>-<vX.Y.Z> (the signed, notarized macOS archive) and, when the
#          tool has a .github/workflows/release.yml, every asset of
#          sunfmin/<repo>'s own release <vX.Y.Z> (each platform's archive and
#          SHA256SUMS), waited for at most WAIT seconds (default 2700);
#       3. writes the tap's Formula/<repo>.rb (this tap's, pointed at AtomGit)
#          and README row, pushes it, and puts the formula on the tap's
#          `latest` release.
#       Needs AG_TOKEN (an AtomGit personal access token of sunfminag),
#       GH_TOKEN, gh and ag-cli (Homebrew's atomgit-cli). Each step converges:
#       a run again on the same tag leaves the same state.
#   atomgit.sh formula <formula> <repo> <vX.Y.Z>
#       prints this tap's formula with its url and homepage AtomGit's.
#   atomgit.sh readme <readme> <repo> <X.Y.Z>
#       rewrites the version in <readme>'s table row for <repo>.
#
# atomgit_test.sh tests `formula` and `readme`.
set -eu

OWNER=sunfminag
HOST=https://atomgit.com
TAP=sunfmin/homebrew-tap

formula() {
    f=$1 repo=$2 tag=$3
    from="https://github.com/$TAP/releases/download/$repo-$tag/"
    grep -qF "url \"$from" "$f" || { echo "atomgit: $f's url is not under $from" >&2; exit 1; }
    sed -e "s|url \"$from|url \"$HOST/$OWNER/$repo/releases/download/$tag/|" \
        -e "s|url \"https://github.com/sunfmin/$repo/releases/download/$tag/|url \"$HOST/$OWNER/$repo/releases/download/$tag/|" \
        -e "s|^\( *homepage \)\"https://github.com/sunfmin/$repo\"|\1\"$HOST/$OWNER/$repo\"|" "$f"
}

check_assets() {
    # Each OS or architecture has its own URL and digest.
    awk '/^[[:space:]]*url "/ { file=$2; sub(/.*\//, "", file); gsub(/"/, "", file) }
         /^[[:space:]]*sha256 "/ && file { gsub(/"/, "", $2); print file, $2; file="" }
         END { if (file) exit 1 }' "$1" >"$2/.checks" || return 1
    [ -s "$2/.checks" ] || return 1
    while read -r file expected; do
        [ -f "$2/$file" ] || { echo "atomgit: missing $file" >&2; return 1; }
        actual=$(shasum -a 256 "$2/$file" | cut -d' ' -f1)
        [ "$actual" = "$expected" ] || { echo "atomgit: wrong hash for $file" >&2; return 1; }
    done <"$2/.checks"
}

readme() {
    file=$1 repo=$2 version=$3
    grep -q "^| \`$repo\` |" "$file" || { echo "atomgit: $file has no table row for $repo" >&2; exit 1; }
    sed -e "/^| \`$repo\` |/s/[0-9][0-9]*\.[0-9][0-9]*\.[0-9][0-9]*/$version/g" "$file" >"$file.new"
    mv "$file.new" "$file"
}

mirror() {
    repo=$1 tag=$2 ghtap=$3 tool=$4
    version=${tag#v}
    : "${AG_TOKEN:?AG_TOKEN is not set}"
    basic=$(printf '%s:%s' "$OWNER" "$AG_TOKEN" | base64 | tr -d '\n')
    g() { git -c "http.$HOST/.extraheader=Authorization: Basic $basic" "$@"; }
    ag() { ag-cli --token "$AG_TOKEN" "$@"; }
    # upload <owner/repo> <tag> <file>: AtomGit's gateway answers an upload
    # 502 now and then (seen on a 6 MB archive); --overwrite makes a retry safe.
    upload() {
        n=1
        until ag release upload "$1" "$2" "$3" --overwrite >/dev/null; do
            [ "$n" -lt 3 ] || { echo "atomgit: could not upload $(basename "$3") to $1 $2" >&2; exit 1; }
            sleep $((n * 20))
            n=$((n + 1))
        done
    }

    work=$(mktemp -d)
    tap=$work/tap
    g clone --quiet --depth 1 "$HOST/$OWNER/homebrew-tap.git" "$tap"
    [ -f "$tap/Formula/$repo.rb" ] || {
        echo "$repo is not mirrored: $OWNER/homebrew-tap has no Formula/$repo.rb"
        return 0
    }

    # 1. The source, which `npx skills add` and the formula's homepage read.
    # main moves only forward: a mirror that diverged fails here. The tag is
    # forced: a cut that failed after this push and was tried again tags the
    # same version anew (another tag object), and GitHub's is the one to keep.
    g -C "$tool" push --quiet "$HOST/$OWNER/$repo.git" \
        "+refs/tags/$tag:refs/tags/$tag" "refs/remotes/origin/main:refs/heads/main"
    echo "pushed $tag and main to $OWNER/$repo"

    # 2. The release's assets.
    assets=$work/assets
    mkdir -p "$assets"
    gh release download "$repo-$tag" -R "$TAP" -D "$assets"
    missing=
    if [ -f "$tool/.github/workflows/release.yml" ]; then
        limit=$(( $(date +%s) + ${WAIT:-2700} ))
        until gh release view "$tag" -R "sunfmin/$repo" --json assets --jq '.assets[].name' 2>/dev/null | grep -qx SHA256SUMS; do
            [ "$(date +%s)" -lt "$limit" ] || { missing=1; break; }
            echo "waiting for sunfmin/$repo's release $tag (its release.yml)"
            sleep 60
        done
        [ -n "$missing" ] || gh release download "$tag" -R "sunfmin/$repo" -D "$assets" --clobber
    fi
    ag release view "$OWNER/$repo" "$tag" >/dev/null 2>&1 \
        || ag release create "$OWNER/$repo" "$tag" --name "$repo $version" \
            --body "$repo $version, mirrored from GitHub: the Developer ID signed, notarized macOS build (sunfmin/homebrew-tap), and each platform's build (sunfmin/$repo) when it has them."
    for a in "$assets"/*; do
        upload "$OWNER/$repo" "$tag" "$a"
        echo "uploaded $(basename "$a") to $OWNER/$repo $tag"
    done

    # 3. The formula, its archive the same bytes as this tap's.
    formula "$ghtap/Formula/$repo.rb" "$repo" "$tag" >"$tap/Formula/$repo.rb"
    check_assets "$tap/Formula/$repo.rb" "$assets"
    ruby -c "$tap/Formula/$repo.rb" >/dev/null
    readme "$tap/README.md" "$repo" "$version"
    git -C "$tap" config user.name "github-actions[bot]"
    git -C "$tap" config user.email "41898282+github-actions[bot]@users.noreply.github.com"
    git -C "$tap" add Formula/"$repo".rb README.md
    if git -C "$tap" diff --cached --quiet; then
        echo "$OWNER/homebrew-tap's $repo is $version already"
    else
        git -C "$tap" commit --quiet -m "$repo $version"
        # Another tool's run may have pushed meanwhile.
        i=0
        until g -C "$tap" push --quiet origin HEAD:main; do
            i=$((i + 1))
            [ "$i" -lt 5 ] || { echo "atomgit: could not push $OWNER/homebrew-tap" >&2; exit 1; }
            sleep $((i * 3))
            g -C "$tap" pull --quiet --rebase origin main
        done
        echo "pushed $OWNER/homebrew-tap Formula/$repo.rb $version"
    fi
    upload "$OWNER/homebrew-tap" latest "$tap/Formula/$repo.rb"
    echo "put Formula/$repo.rb on $OWNER/homebrew-tap's latest release"
    rm -rf "$work"
    [ -z "$missing" ] || {
        echo "atomgit: sunfmin/$repo has no release $tag with SHA256SUMS after ${WAIT:-2700}s: its platforms' archives are not mirrored; run again once it has" >&2
        exit 1
    }
}

cmd=${1:-}
[ $# -gt 0 ] && shift
case $cmd in
mirror) [ $# -eq 4 ] || cmd= ;;
formula | readme) [ $# -eq 3 ] || cmd= ;;
check_assets) [ $# -eq 2 ] || cmd= ;;
*) cmd= ;;
esac
[ -n "$cmd" ] || {
    echo "usage: atomgit.sh mirror <repo> <vX.Y.Z> <tap-checkout> <tool-checkout> | formula <formula> <repo> <vX.Y.Z> | readme <readme> <repo> <X.Y.Z> | check_assets <formula> <dir>" >&2
    exit 2
}
"$cmd" "$@"
