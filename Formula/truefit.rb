# audience: agent
class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.51/truefit-0.1.51-macos-universal.tar.gz"
  sha256 "7beaa9ff5b27a306d7c460a6dde2f8616875d4386f77ecea1db9c1ddb41dc4f7"
  version "0.1.51"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
