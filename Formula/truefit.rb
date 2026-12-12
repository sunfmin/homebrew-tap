class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.44/truefit-0.1.44-macos-universal.tar.gz"
  sha256 "3656cadceecd8a3d77fc20da5e13d11c35bf05e3cc96bf237810dcc4df0d0101"
  version "0.1.44"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
