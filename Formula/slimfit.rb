class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.188/slimfit-0.1.188-macos-universal.tar.gz"
  sha256 "f7dd5938e1d4b6f2e77ac63bd7db7f4cf76eb3cc4e46d3cb2ac5d0e6dd8d2750"
  version "0.1.188"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
