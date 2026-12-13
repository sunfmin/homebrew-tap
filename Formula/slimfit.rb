class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.187/slimfit-0.1.187-macos-universal.tar.gz"
  sha256 "753a53fe6499bf1511d479b59f49edf045a65f7328e0bd1814df20f17e86a865"
  version "0.1.187"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
