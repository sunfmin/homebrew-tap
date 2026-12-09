class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.162/slimfit-0.1.162-macos-universal.tar.gz"
  sha256 "13f4520cf2a79a68d02ab30f11d10c1b9318749355ca8abb88c34f60a39b2b53"
  version "0.1.162"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
