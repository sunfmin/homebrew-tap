class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.24/truefit-0.1.24-macos-universal.tar.gz"
  sha256 "c147fe3c83a991846ff8ade5db1120d933cb695b2ba6f942939037a8af3abc6f"
  version "0.1.24"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
