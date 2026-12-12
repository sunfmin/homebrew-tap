class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.176/slimfit-0.1.176-macos-universal.tar.gz"
  sha256 "9e3201f5611ca16e01a05af18bdb89f31a1a35747dc5b79ef2c8c707f9e78dd0"
  version "0.1.176"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
