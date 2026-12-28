class Stablehand < Formula
  # audience: agent
  # agent-when: Use when logging an agent engine account in, reading its quota, or picking which engine, model and account to start.
  desc "Logs agent engine accounts in, tracks their usage and picks the next one to use"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.172/stablehand-0.1.172-macos-universal.tar.gz"
  sha256 "a6bf1861a41af7e455000621f88a96f0db41beacd27fa76c1d25a68a70553a9b"
  version "0.1.172"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
