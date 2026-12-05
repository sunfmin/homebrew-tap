class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.101/slimfit-0.1.101-macos-universal.tar.gz"
  sha256 "67dcc7b0b98f2f88da45383975ad7f818b61689b1f40ccbaca81015b3fd28d83"
  version "0.1.101"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
