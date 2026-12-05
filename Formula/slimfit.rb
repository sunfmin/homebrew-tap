class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.96/slimfit-0.1.96-macos-universal.tar.gz"
  sha256 "0fd8d849e4c91dbaa78d18aa2440f74f6715670e845a90429ee2234200e8974a"
  version "0.1.96"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
