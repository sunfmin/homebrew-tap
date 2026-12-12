class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.45/truefit-0.1.45-macos-universal.tar.gz"
  sha256 "b6752eb0a3ef41d6d213f960ff1bdd387516aa33bba1178a097b394229994ed0"
  version "0.1.45"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
