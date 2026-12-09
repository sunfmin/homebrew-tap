class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.40/truefit-0.1.40-macos-universal.tar.gz"
  sha256 "763528e24031b63b3b72d6732da2585dbf745328778765ee803602148809ff2f"
  version "0.1.40"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
