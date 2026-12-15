# audience: agent
class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.53/truefit-0.1.53-macos-universal.tar.gz"
  sha256 "35b3e4eeb0172e8efe6ead60ce51f7369c7432242c70e097b59993c22bcae66d"
  version "0.1.53"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
