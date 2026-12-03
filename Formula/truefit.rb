class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.29/truefit-0.1.29-macos-universal.tar.gz"
  sha256 "e5a9151b0e5a0625edbf768fe905333fef298b97968d14bd048a24feff77b0cb"
  version "0.1.29"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
