class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.171/slimfit-0.1.171-macos-universal.tar.gz"
  sha256 "9e058b6e117d87dc36193a2458ff6c023100317e7dbd25a5efdf48453ff16e43"
  version "0.1.171"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
