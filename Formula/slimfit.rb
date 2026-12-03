class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.77/slimfit-0.1.77-macos-universal.tar.gz"
  sha256 "3ba4a6fddf62720e0685dfc49e6d15b9daf7062f0277432b163cb9e941036e18"
  version "0.1.77"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
