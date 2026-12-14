# audience: agent
class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.50/truefit-0.1.50-macos-universal.tar.gz"
  sha256 "c8f345b313c559f30a3765ca33b77e0ba7d10c028fc4d13a55d07c72c7a3e4ce"
  version "0.1.50"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
