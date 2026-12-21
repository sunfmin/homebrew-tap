# audience: agent
class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  version "0.1.56"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.56/truefit-0.1.56-macos-universal.tar.gz"
    sha256 "d7f050cb88f587434dd79f9902c8e40139724afba0e5fefd3759d90fb12abfa5"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.56/truefit-0.1.56-linux-arm64.tar.gz"
      sha256 "@FIT_ARM64_SHA256@"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.56/truefit-0.1.56-linux-x86_64.tar.gz"
      sha256 "@FIT_X86_64_SHA256@"
    end
  end

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
