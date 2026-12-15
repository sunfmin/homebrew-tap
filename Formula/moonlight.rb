class Moonlight < Formula
  # audience: agent
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.21/moonlight-0.1.21-macos-arm64.tar.gz"
  sha256 "e18647c1a7b0ff9b77407dd179d14011f3f6929ef6214d79ea5ad1c3b391e01e"
  version "0.1.21"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
