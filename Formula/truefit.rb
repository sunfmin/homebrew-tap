class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.47/truefit-0.1.47-macos-universal.tar.gz"
  sha256 "da11cd3af06a86656011ac58225b19a16dd11e7709c004948fcecbc30a74e09a"
  version "0.1.47"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
