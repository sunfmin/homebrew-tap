class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.103/slimfit-0.1.103-macos-universal.tar.gz"
  sha256 "7d24b418ecaa9ded8b60777244f80cadc67ccc192dd19f33b94e3c7284bfd689"
  version "0.1.103"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
