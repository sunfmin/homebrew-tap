class Md2json < Formula
  desc "Converts Markdown (CommonMark + GFM) to an mdast-style JSON tree"
  homepage "https://github.com/sunfmin/md2json"
  version "0.2.3"

  on_macos do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.3/md2json-darwin-amd64"
      sha256 "ca042d05554c10257fcdeca4fa1a586691470b6f2de75b8b3eb44e93c320e53e"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.3/md2json-darwin-arm64"
      sha256 "fbb3fedd361d6a4fc4b8e92e93ee00d9e21b11d7bb899f828737d16991b01156"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.3/md2json-linux-amd64"
      sha256 "cd6bbcdd2df34dd1d10b558b10c8fce61c3ea98241fe093a4b2b22dca248d5cd"
    end
    on_arm do
      url "https://github.com/sunfmin/md2json/releases/download/v0.2.3/md2json-linux-arm64"
      sha256 "f761088414a71fbfa8a4608954a2c9662627cf4d6095dc3c98b208005e9ad560"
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
