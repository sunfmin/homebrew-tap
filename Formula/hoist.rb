class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.82"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.82/hoist-0.1.82-macos-universal.tar.gz"
    sha256 "b3e4ac263210e9b5894ed9a834b60578212cfb8728f74b1a551417c973e78f0e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.82/hoist-0.1.82-linux-arm64.tar.gz"
      sha256 "98e136e51ff8083dc84b65e30470a14f1d220f41ffb02678f3d8e086901b82f6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.82/hoist-0.1.82-linux-x86_64.tar.gz"
      sha256 "3e59c622b4580932b6b0e552e74d516f23411eda552cbb86139ad84715919cf2"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
