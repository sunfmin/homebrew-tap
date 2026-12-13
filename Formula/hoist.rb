class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.91"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.91/hoist-0.1.91-macos-universal.tar.gz"
    sha256 "6678fdb5ce59ff0c8de8461fcd0e3c8256edf8b207bedfeeff841fae52fc7ca8"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.91/hoist-0.1.91-linux-arm64.tar.gz"
      sha256 "f43a07b764b25037904db6a699ba819fd0b34820cc9afc0bda2f149a6c7b2263"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.91/hoist-0.1.91-linux-x86_64.tar.gz"
      sha256 "a521ee2ee0ad98c2daac0a26ded03ccecd8447230f884d2288e560d0dca8750d"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
