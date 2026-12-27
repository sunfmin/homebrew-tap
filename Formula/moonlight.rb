class Moonlight < Formula
  # audience: agent
  # agent-when: Use when showing the owner app screens to review, reading their notes or approvals, or opening live screens (现场).
  desc "Looks up local screenshot review commands and checks a Moonlight install"
  homepage "https://github.com/sunfmin/moonlight"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/moonlight-v0.1.45/moonlight-0.1.45-macos-arm64.tar.gz"
  sha256 "787aacaf39cc06e8eee0d407e1c129b40152d9c062dd3e93742a738bc2bd124e"
  version "0.1.45"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "moonlight"
  end

  test do
    assert_equal "moonlight #{version}", shell_output("#{bin}/moonlight --version").strip
  end
end
