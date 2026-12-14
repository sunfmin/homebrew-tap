class FactoriumOrca < Formula
  # audience: agent
  # agent-when: Use when inspecting or troubleshooting factorium-orca commands, the Orca workspace and terminal backend for factorium.
  desc "Gives factorium's workers Orca workspaces and terminals"
  homepage "https://github.com/sunfmin/factorium-orca"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/factorium-orca-v0.1.11/factorium-orca-0.1.11-macos-arm64.tar.gz"
  sha256 "150b160a711816bb08a795f4e83ec37e760797093681f6ad1e6c3b739dd7a7fd"
  version "0.1.11"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "factorium-orca"
  end

  test do
    assert_equal "factorium-orca #{version}", shell_output("#{bin}/factorium-orca --version").strip
  end
end
