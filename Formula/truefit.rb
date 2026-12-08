class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.37/truefit-0.1.37-macos-universal.tar.gz"
  sha256 "f407ed94b782aa5cf56a9777c208c8d7717473f839235d67830d07aadd92ca5b"
  version "0.1.37"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
