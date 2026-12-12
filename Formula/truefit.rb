class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.49/truefit-0.1.49-macos-universal.tar.gz"
  sha256 "25f91bd559a2d7dab47bdad159ad53f641a449c6d4cde98b413a39942840d55b"
  version "0.1.49"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
