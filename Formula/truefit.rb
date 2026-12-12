class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.48/truefit-0.1.48-macos-universal.tar.gz"
  sha256 "c54d331aa2b6a348ff00b1a16129ab1d6d05d1f7980067bd5602447185609135"
  version "0.1.48"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
