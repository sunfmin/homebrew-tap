class Stablehand < Formula
  # audience: agent
  # agent-when: Use when logging an agent engine account in, reading its quota, or picking which engine, model and account to start.
  desc "Logs agent engine accounts in, tracks their usage and picks the next one to use"
  homepage "https://github.com/sunfmin/stablehand"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/stablehand-v0.1.170/stablehand-0.1.170-macos-universal.tar.gz"
  sha256 "623fc91ff2ed735462ffe2aebf1d7a84f5ba2bf5ac596c0ec2ad139f6cb9d402"
  version "0.1.170"

  depends_on :macos

  def install
    bin.install "stablehand"
  end

  test do
    assert_equal "stablehand #{version}", shell_output("#{bin}/stablehand --version").strip
  end
end
