class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.41/truefit-0.1.41-macos-universal.tar.gz"
  sha256 "0adc510b8d48beb460ce084de47a34a3952c1ff7b12e00469f1c0d7e53d2ada4"
  version "0.1.41"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
