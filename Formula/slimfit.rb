class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.76/slimfit-0.1.76-macos-universal.tar.gz"
  sha256 "9b2c5b99137bfeab4a92d58ba65859b3169514b593fc7c2bedc879d65c93195c"
  version "0.1.76"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
