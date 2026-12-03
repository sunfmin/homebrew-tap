class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.30/truefit-0.1.30-macos-universal.tar.gz"
  sha256 "b86389446c67bcc538dd25baf659cbb0a5b24c6af6d443f1ac14aca1e9d5f7c4"
  version "0.1.30"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
