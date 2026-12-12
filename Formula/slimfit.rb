class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.183/slimfit-0.1.183-macos-universal.tar.gz"
  sha256 "46ddf071886b413301b809b683dae2064bea456c2ed0f39e513e6e93db956c44"
  version "0.1.183"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
