#!/bin/sh
# Fill the two Linux hashes in a Tide formula only after the tagged release
# has published its checksums and both downloads match. The signed Mac
# archive comes from this tap, Linux archives from the tool's repository.
set -eu
repo=$1 tag=$2 formula=$3
case $repo in ''|*[!a-z0-9-]*) exit 2 ;; esac
printf '%s\n' "$tag" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+$' || exit 2
if ! grep -q '@LINUX_' "$formula"; then
    cat "$formula"
    exit 0
fi
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
base=$repo-${tag#v}-linux
url=https://github.com/sunfmin/$repo/releases/download/$tag
for arch in arm64 x86_64; do
    grep -Fq "url \"$url/$base-$arch.tar.gz\"" "$formula" || exit 1
done
# The tag starts both workflows. Do not use another version's assets.
# The tool's build can itself wait long for a runner, and waiting here is free.
deadline=$(( $(date +%s) + ${LINUX_WAIT_SECONDS:-2400} ))
until gh release download "$tag" -R "sunfmin/$repo" -D "$dir" --clobber \
        -p SHA256SUMS -p "$base-arm64.tar.gz" -p "$base-x86_64.tar.gz" >&2 &&
    [ -s "$dir/SHA256SUMS" ] && [ -s "$dir/$base-arm64.tar.gz" ] && [ -s "$dir/$base-x86_64.tar.gz" ]; do
    [ "$(date +%s)" -lt "$deadline" ] || { echo "::error::Missing Linux archives for $repo $tag after the whole wait: see https://github.com/sunfmin/$repo/actions, and run this again once $url has them" >&2; exit 1; }
    sleep 15
done
digest() {
    actual=$(shasum -a 256 "$dir/$1" | cut -d' ' -f1)
    expected=$(awk -v file="$1" '$2 == file {print $1}' "$dir/SHA256SUMS")
    [ -n "$actual" ] && [ "$actual" = "$expected" ] || {
        echo "Bad or missing SHA256SUMS entry for $1" >&2
        exit 1
    }
    printf '%s' "$actual"
}
arm=$(digest "$base-arm64.tar.gz")
intel=$(digest "$base-x86_64.tar.gz")
sed -e "s/@LINUX_ARM64_SHA256@/$arm/g" -e "s/@LINUX_X86_64_SHA256@/$intel/g" "$formula"
