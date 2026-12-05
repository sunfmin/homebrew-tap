class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.100/slimfit-0.1.100-macos-universal.tar.gz"
  sha256 "c359d115e66203da8f6363e10325a315cf0ff8dfaa9545b8f4c24ac9e4ed9514"
  version "0.1.100"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
