class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.46/truefit-0.1.46-macos-universal.tar.gz"
  sha256 "207bb50fcd9823e29372a5f499fddb4d9bb8aefee69882c765e64681edf80153"
  version "0.1.46"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
