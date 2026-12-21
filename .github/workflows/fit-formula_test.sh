#!/bin/sh
set -eu
script=$(dirname "$0")/fit-formula.sh
dir=$(mktemp -d)
trap 'rm -rf "$dir"' EXIT
head=0123456789012345678901234567890123456789
name=docfit-1.2.3
url=https://github.com/sunfmin/homebrew-tap/releases/download/docfit-v1.2.3
for platform in linux-arm64 linux-x86_64 windows-x86_64; do
    echo "$head" >"$dir/$name-$platform.commit"
done
for file in linux-arm64.tar.gz linux-x86_64.tar.gz macos-universal.tar.gz windows-x86_64.zip; do
    echo "$file" >"$dir/$name-$file"
done
cat >"$dir/in" <<EOF
url "$url/$name-linux-arm64.tar.gz"
sha256 "@FIT_ARM64_SHA256@"
url "$url/$name-linux-x86_64.tar.gz"
sha256 "@FIT_X86_64_SHA256@"
EOF
fill() {
    "$script" docfit v1.2.3 "$head" "$dir" "$dir/in" >"$dir/out"
}
fill
(cd "$dir" && shasum -a 256 -c SHA256SUMS)
test "$(wc -l <"$dir/SHA256SUMS" | tr -d ' ')" = 4
grep -qF "$head" "$dir/SOURCE.txt"
"$(dirname "$0")/atomgit.sh" check_assets "$dir/out" "$dir"
echo wrong >"$dir/$name-linux-arm64.commit"
if fill; then echo "accepted a different commit" >&2; exit 1; fi
echo "$head" >"$dir/$name-linux-arm64.commit"
rm "$dir/$name-windows-x86_64.zip"
if fill; then echo "accepted an incomplete release" >&2; exit 1; fi
