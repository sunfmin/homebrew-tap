class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.15"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.15/hoist-0.1.15-macos-universal.tar.gz"
    sha256 "8b9b0bc30281088336d3fe3e1d091d6d9ca44ed6418e6f447331adaf38da0407"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.15/hoist-0.1.15-linux-arm64.tar.gz"
      sha256 "91e5d3cecc739b695d3772880da46d2402e53ceae428643003b4089a21fa9819"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.15/hoist-0.1.15-linux-x86_64.tar.gz"
      sha256 "620cbbe53750d272a98b516f6c6e353e4418ef2d8b98212fcc9f19418241f052"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
