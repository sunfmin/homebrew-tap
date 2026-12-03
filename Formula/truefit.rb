class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.27/truefit-0.1.27-macos-universal.tar.gz"
  sha256 "5ba322a2d86b36e12347b4ee2d061fd2b15ddd0b890427bf59ac8984e00779fa"
  version "0.1.27"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
