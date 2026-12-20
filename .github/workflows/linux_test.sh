#!/bin/sh
set -eu
here=$(cd "$(dirname "$0")" && pwd)
tmp=$(mktemp -d)
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
export PATH="$tmp:$PATH" LINUX_WAIT_SECONDS=0
cat >gh <<'SH'
#!/bin/sh
set -eu
[ "$1 $2 $3 $4 $5 $6" = 'release download v1.2.3 -R sunfmin/demo -D' ]
cp assets/demo-*-linux* assets/SHA256SUMS "$7/"
SH
chmod +x gh
mkdir assets
for os in macos-arm64 linux-arm64 linux-x86_64; do echo "$os" >"assets/demo-1.2.3-$os.tar.gz"; done
(cd assets && shasum -a 256 *linux* >SHA256SUMS)
mac=$(shasum -a 256 assets/*macos* | cut -d' ' -f1)
cat >input <<RB
  on_macos do
    depends_on arch: :arm64
    url "https://github.com/sunfmin/homebrew-tap/releases/download/demo-v1.2.3/demo-1.2.3-macos-arm64.tar.gz"
    sha256 "$mac"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/demo/releases/download/v1.2.3/demo-1.2.3-linux-arm64.tar.gz"
      sha256 "@LINUX_ARM64_SHA256@"
    end
    on_intel do
      url "https://github.com/sunfmin/demo/releases/download/v1.2.3/demo-1.2.3-linux-x86_64.tar.gz"
      sha256 "@LINUX_X86_64_SHA256@"
    end
  end
RB
"$here/arch.sh" formula arm64 input
"$here/linux.sh" demo v1.2.3 input >filled
"$here/atomgit.sh" formula filled demo v1.2.3 >mirrored
[ "$(grep -c 'url "https://atomgit.com/sunfminag/demo/releases/download/v1.2.3/' mirrored)" -eq 3 ]
"$here/atomgit.sh" check_assets mirrored assets
echo changed >assets/demo-1.2.3-linux-arm64.tar.gz
if "$here/atomgit.sh" check_assets mirrored assets 2>/dev/null; then exit 1; fi
if "$here/linux.sh" demo v1.2.3 input >/dev/null 2>&1; then exit 1; fi
sed '/on_linux/,$d' input >maconly
"$here/linux.sh" demo v1.2.3 maconly >out
cmp maconly out
echo 'linux_test: ok'
