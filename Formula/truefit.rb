class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.23/truefit-0.1.23-macos-universal.tar.gz"
  sha256 "b5ed91e3a2bc2f5ec2a3e2ff6f041b8ea2a302abf0862b85203cc6f711fc3440"
  version "0.1.23"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
