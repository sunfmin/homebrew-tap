class Md2json < Formula
  desc "Converts Markdown (CommonMark + GFM) to an mdast-style JSON tree"
  homepage "https://github.com/sunfmin/md2json"
  version "0.2.2"

  on_macos do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.2/md2json-darwin-amd64"
      sha256 "94a01cde106dabfc5281428212a68da4bb2ee70222462487d51627cc03bfc0a0"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.2/md2json-darwin-arm64"
      sha256 "daf0520db6fbb6ddd527bc82ba47dfed20aa1d0d6e9f718d0dea880267e213ef"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.2/md2json-linux-amd64"
      sha256 "0406c1fa662c9c7d9422a00584c6fbfa84204e8aaa40c52dc628b121936e5ff8"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.2/md2json-linux-arm64"
      sha256 "d2cf6b7c823cc28f1619820c7d98ea07f0620d134729b3f0fec2e831a6bd3567"
    end
  end

  def install
    binary = Dir["md2json-*"].first
    bin.install binary => "md2json"
  end

  test do
    assert_match "md2json #{version}", shell_output("#{bin}/md2json -V")
  end
end
