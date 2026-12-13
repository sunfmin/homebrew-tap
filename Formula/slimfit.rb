class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.191/slimfit-0.1.191-macos-universal.tar.gz"
  sha256 "0f96ecdc4cfff5406fbcc50098c3ab8a73aa77fa7e256e0890c469bcf90b597d"
  version "0.1.191"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
