class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.39/truefit-0.1.39-macos-universal.tar.gz"
  sha256 "bc50136b37bf227e441031967dbc98f2c32c927f4bfcc39672239e955fb4c05d"
  version "0.1.39"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
