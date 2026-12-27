# audience: agent
class Truefit < Formula
  desc "Keeps a system's tests and models true to the real system"
  homepage "https://github.com/sunfmin/truefit"
  license "MIT"
  version "0.1.59"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.59/truefit-0.1.59-macos-universal.tar.gz"
    sha256 "67c89614fad1481c13b6966281070c2425185d9db4f605c7691ac8c7686c5288"
  end

  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.59/truefit-0.1.59-linux-arm64.tar.gz"
      sha256 "a5370cada4c0b19121b31a52a9f233ac74e2448782e9050c1837fbb786058f92"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/truefit-v0.1.59/truefit-0.1.59-linux-x86_64.tar.gz"
      sha256 "65dcf47980c9a4cec2f043d8c1a148035834cb63a0405638d43000805921346d"
    end
  end

  def install
    bin.install "truefit"
  end

  test do
    assert_equal "truefit #{version}", shell_output("#{bin}/truefit --version").strip
  end
end
