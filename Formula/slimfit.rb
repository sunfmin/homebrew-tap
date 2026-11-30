class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.66/slimfit-0.1.66-macos-universal.tar.gz"
  sha256 "a37b7c32919b8b5caa9b8a5ca56260a50812ffbd4b15fa40636ec72d6242f843"
  version "0.1.66"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
