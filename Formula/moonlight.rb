class Moonlight < Formula
  # audience: agent
  # agent-when: Use when showing the owner app screens to review, reading their notes or approvals, or opening live screens (现场).
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.44/moonlight-0.1.44-macos-arm64.tar.gz"
  sha256 "7c297780ac01fe97c46b04a04ef4d500675867f3fe3b63d693e89224e7b8be1d"
  version "0.1.44"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
