# audience: agent
class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.52/truefit-0.1.52-macos-universal.tar.gz"
  sha256 "70f4d0afaf09d064063ead41acfd02752e6d443f568dc898a9c5c2fb28e6e5b2"
  version "0.1.52"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
