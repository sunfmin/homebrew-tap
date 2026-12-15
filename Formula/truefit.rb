# audience: agent
class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.54/truefit-0.1.54-macos-universal.tar.gz"
  sha256 "409fcd90c7738a74d31c7588634ba8c42fcbce6e36e4f21170777e7fdd3a6bca"
  version "0.1.54"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
