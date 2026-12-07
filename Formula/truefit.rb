class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.33/truefit-0.1.33-macos-universal.tar.gz"
  sha256 "67fa05677f7f497c0018bbbf7a306cbf204c6ee29570bca16ec84f65fc1516ce"
  version "0.1.33"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
