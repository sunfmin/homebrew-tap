class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.1"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.1/frictionfit-0.1.1-macos-universal.tar.gz"
    sha256 "f81e5c37af8a916b1aceeb59e46243eb874409829e6dcb670a1caae4a27b8be8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.1/frictionfit-0.1.1-linux-arm64.tar.gz"
      sha256 "966d3e2160c3d0e39434e37037437b766b9af1bceb9ad7ac376648f6f2c31869"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.1/frictionfit-0.1.1-linux-x86_64.tar.gz"
      sha256 "607813d2bba8a1e720133675eefcc2ca7a893ed7f39b1b4d3fdc7efec4a9832e"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
