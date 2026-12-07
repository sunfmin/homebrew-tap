class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.133/slimfit-0.1.133-macos-universal.tar.gz"
  sha256 "aa16ae110f4968278807e6717fde2643d433d99ee2de8c823ab73d23c1935647"
  version "0.1.133"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
