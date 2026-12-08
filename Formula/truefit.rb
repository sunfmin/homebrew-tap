class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.35/truefit-0.1.35-macos-universal.tar.gz"
  sha256 "905b79795121ed183bd0ffc1cc634f05e3ee5d09cd3bc9c2772b8aadd89889a4"
  version "0.1.35"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
