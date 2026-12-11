class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.43/truefit-0.1.43-macos-universal.tar.gz"
  sha256 "093705d05f8f0dbb66727e85b903f91dd99081d64f101478d85cb98a8386d88b"
  version "0.1.43"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
