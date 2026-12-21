#!/bin/sh
# Check that every native job built the commit signed by the Mac job.
# Each runner records HEAD next to its archive, outside the package.
set -eu
name=$1 tag=$2 head=$3 dir=$4 formula=$5
case $name in slimfit|docfit|truefit) ;; *) exit 2 ;; esac
printf '%s\n' "$tag" | grep -Eq '^v[0-9]+\.[0-9]+\.[0-9]+$' || exit 2
printf '%s\n' "$head" | grep -Eq '^[0-9a-f]{40}$' || exit 2
base=$name-${tag#v}
url=https://github.com/sunfmin/homebrew-tap/releases/download/$name-$tag
for target in linux-arm64 linux-x86_64 windows-x86_64; do
    file=$base-$target
    [ "$(cat "$dir/$file.commit")" = "$head" ] || { echo "Wrong source for $file" >&2; exit 1; }
    case $target in
        linux-*) file=$file.tar.gz; grep -Fq "url \"$url/$file\"" "$formula" || exit 1 ;;
        windows-*) file=$file.zip ;;
    esac
    [ -s "$dir/$file" ] || { echo "Missing $file" >&2; exit 1; }
done
for arch in ARM64 X86_64; do
    grep -Fq "@FIT_${arch}_SHA256@" "$formula" || exit 1
done
(
    cd "$dir"
    shasum -a 256 "$base-linux-arm64.tar.gz" "$base-linux-x86_64.tar.gz" "$base-macos-universal.tar.gz" "$base-windows-x86_64.zip" >SHA256SUMS
    printf 'Source https://github.com/sunfmin/%s/commit/%s\n' "$name" "$head" >SOURCE.txt
)
arm=$(awk 'NR==1 {print $1}' "$dir/SHA256SUMS")
intel=$(awk 'NR==2 {print $1}' "$dir/SHA256SUMS")
sed -e "s/@FIT_ARM64_SHA256@/$arm/g" -e "s/@FIT_X86_64_SHA256@/$intel/g" "$formula"
