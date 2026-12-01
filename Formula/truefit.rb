class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.25/truefit-0.1.25-macos-universal.tar.gz"
  sha256 "1b5fe8aa162a71fa1355dfcf239f00919309b71878bf041fe8f00e415979067b"
  version "0.1.25"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
