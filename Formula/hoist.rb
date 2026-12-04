class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.3"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.3/hoist-0.1.3-macos-universal.tar.gz"
    sha256 "5fc74a992f0b408cabfc633bf24590de2616bf89f1fe1f5bbc7c394d3a1cbe00"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.3/hoist-0.1.3-linux-arm64.tar.gz"
      sha256 "d99a9366079122633a0fd9e3212fbf3e5c490c772f6c2296f854d255848c689c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.3/hoist-0.1.3-linux-x86_64.tar.gz"
      sha256 "95043696f5c70aeb718b3b54957e970369649fdf5f5dadc6d4f4733924fc5f03"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
