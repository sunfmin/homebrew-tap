class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.32/truefit-0.1.32-macos-universal.tar.gz"
  sha256 "cbd4e3b1f3820a5eca43465b56b296b116a3e67037ca1b787f8b36b2a4071cb2"
  version "0.1.32"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
