class Slimfit < Formula
  # audience: agent
  desc "Keeps a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.210/slimfit-0.1.210-macos-universal.tar.gz"
  sha256 "7256edcec6acbfac043e29e59d1a04c67c07972d1b1fcf6f408597f15a5a881d"
  version "0.1.210"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
