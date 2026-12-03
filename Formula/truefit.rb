class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.28/truefit-0.1.28-macos-universal.tar.gz"
  sha256 "db9e674af9c7378fb081d62eb124fafa0ea72e99f3db140c13fee0a8fe9df0b1"
  version "0.1.28"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
