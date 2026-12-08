class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.38/truefit-0.1.38-macos-universal.tar.gz"
  sha256 "be29d3fc7fb4c8689ccc64db01ef0c8546171e7c78f7b438bea93a892ab3340f"
  version "0.1.38"

  depends_on :macos

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
