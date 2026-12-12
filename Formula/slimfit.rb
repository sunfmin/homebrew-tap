class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.184/slimfit-0.1.184-macos-universal.tar.gz"
  sha256 "35263202114e571c2efef2b2521eb307ef2cf65273162e68f6ade31df76d3401"
  version "0.1.184"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
