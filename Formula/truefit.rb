class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.36/truefit-0.1.36-macos-universal.tar.gz"
  sha256 "dc45dfba03360f45c753daede39278feeba1fc03a98c1cd494fd7cbe3acccc46"
  version "0.1.36"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
