# audience: agent
class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  version "0.1.61"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.61/truefit-0.1.61-macos-universal.tar.gz"
    sha256 "3e91cb819f67df386dff3aa458adf3b3befee8d396cc5210138aa0345822f722"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.61/truefit-0.1.61-linux-arm64.tar.gz"
      sha256 "3f8ee7938330b32d47e39a4b41a073bc1c9fa58166eb35d02a5cf6dcf8ff77d5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.61/truefit-0.1.61-linux-x86_64.tar.gz"
      sha256 "31dcd245785ff2b355eb9f5319c0b35c36b868579ff072a0ab12dee0c2409988"
    end
  end

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
