class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.136/slimfit-0.1.136-macos-universal.tar.gz"
  sha256 "10ad438490581de5df77546714285e056dfb9af269be879e4fe93c7f4ad0b365"
  version "0.1.136"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
