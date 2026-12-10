#!/bin/sh
# atomgit.sh's `formula` and `readme`, the parts that need no AtomGit.
set -eu
here=$(cd "$(dirname "$0")" && pwd)
t=$(mktemp -d)
trap 'rm -rf "$t"' EXIT
fail() { echo "FAIL: $*" >&2; exit 1; }

cat >"$t/wxread.rb" <<'RB'
class Wxread < Formula
  desc "Agent CLI"
  homepage "https://github.com/sunfmin/wxread"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/wxread-v1.2.3/wxread-1.2.3-macos-universal.tar.gz"
  sha256 "abc"
end
RB
"$here/atomgit.sh" formula "$t/wxread.rb" wxread v1.2.3 >"$t/out.rb"
grep -qx '  homepage "https://atomgit.com/sunfminag/wxread"' "$t/out.rb" || fail "homepage: $(cat "$t/out.rb")"
grep -qx '  url "https://atomgit.com/sunfminag/wxread/releases/download/v1.2.3/wxread-1.2.3-macos-universal.tar.gz"' "$t/out.rb" || fail "url: $(cat "$t/out.rb")"
grep -qx '  sha256 "abc"' "$t/out.rb" || fail sha256
if "$here/atomgit.sh" formula "$t/wxread.rb" wxread v9.9.9 >/dev/null 2>&1; then fail "another tag's formula passed"; fi

cat >"$t/README.md" <<'MD'
| 工具 | 版本 | 架构 | Release |
| --- | --- | --- | --- |
| `wxread` | `0.1.21` | macOS Universal | [v0.1.21](https://atomgit.com/sunfminag/wxread/releases/tag/v0.1.21) |
| `kith-and-kin` | `0.1.2` | macOS arm64 | [v0.1.2](https://atomgit.com/sunfminag/kith-and-kin/releases/tag/v0.1.2) |
MD
"$here/atomgit.sh" readme "$t/README.md" wxread 0.1.25
grep -qxF '| `wxread` | `0.1.25` | macOS Universal | [v0.1.25](https://atomgit.com/sunfminag/wxread/releases/tag/v0.1.25) |' "$t/README.md" || fail "wxread row: $(cat "$t/README.md")"
grep -qxF '| `kith-and-kin` | `0.1.2` | macOS arm64 | [v0.1.2](https://atomgit.com/sunfminag/kith-and-kin/releases/tag/v0.1.2) |' "$t/README.md" || fail "kith-and-kin row changed"
if "$here/atomgit.sh" readme "$t/README.md" nope 1.0.0 2>/dev/null; then fail "a missing row passed"; fi
if "$here/atomgit.sh" formula 2>/dev/null; then fail "no arguments passed"; fi
echo "atomgit_test: ok"
