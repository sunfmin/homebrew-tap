class Moonlight < Formula
  # audience: agent
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.19/moonlight-0.1.19-macos-arm64.tar.gz"
  sha256 "dac3f086ad4a0ffd252a79fde75c3cd3311d0a3c0b8f6ac8cd0e971f9af55c96"
  version "0.1.19"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
