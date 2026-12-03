class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.78/slimfit-0.1.78-macos-universal.tar.gz"
  sha256 "55148d0cbe5423e06617ffb65e1eee08b56a0576ee383f31fce7d1317b557d84"
  version "0.1.78"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
