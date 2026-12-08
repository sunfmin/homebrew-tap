class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.63"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.63/hoist-0.1.63-macos-universal.tar.gz"
    sha256 "563492b3673e995203dbe1ee3e143a600be52616bfdef24d49aa1bab53cc1d12"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.63/hoist-0.1.63-linux-arm64.tar.gz"
      sha256 "15f2251200daa2d276041cf854253bf44e4fd25d4b540dc17e0e09d8afb5e396"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.63/hoist-0.1.63-linux-x86_64.tar.gz"
      sha256 "c8856e6041e80f6d5d35ff49a230b1fce99465ecda0b9af5e2cd1842fe401ab1"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
