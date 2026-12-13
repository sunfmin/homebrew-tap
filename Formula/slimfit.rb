class Slimfit < Formula
  desc "Keep a codebase small and its tests few, fast and strong"
  homepage "https://github.com/sunfmin/slimfit"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/slimfit-v0.1.190/slimfit-0.1.190-macos-universal.tar.gz"
  sha256 "6c521b4be9e79de54392bb01e475594d3aa9e0e3ea81b7f23ef1288bb7279115"
  version "0.1.190"

  depends_on :macos

  def install
    bin.install "slimfit"
  end

  test do
    assert_equal "slimfit #{version}", shell_output("#{bin}/slimfit --version").strip
  end
end
