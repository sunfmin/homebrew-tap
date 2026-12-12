class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.181/slimfit-0.1.181-macos-universal.tar.gz"
  sha256 "11fc23e1565bea7150de967d2c0d28941583e5a36a10b964cbbeacdb2e83b743"
  version "0.1.181"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
