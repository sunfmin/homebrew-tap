class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.31/truefit-0.1.31-macos-universal.tar.gz"
  sha256 "088e5c85bb658f8fb1bc753e620bb2fa11eb1dc7e964a0f229910610afa8a457"
  version "0.1.31"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
