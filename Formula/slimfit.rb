class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.65/slimfit-0.1.65-macos-universal.tar.gz"
  sha256 "8c28401892690a16b0ec021860c9323009c32ba3222c557823992002c58f30a1"
  version "0.1.65"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
