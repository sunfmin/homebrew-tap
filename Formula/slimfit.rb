class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.91/slimfit-0.1.91-macos-universal.tar.gz"
  sha256 "60ce3ac9abb48d4e36c6ac6e16f1db39c9aade30dc25be47035c2a48406e933f"
  version "0.1.91"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
