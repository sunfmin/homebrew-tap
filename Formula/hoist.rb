class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.69"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.69/hoist-0.1.69-macos-universal.tar.gz"
    sha256 "2d157269bf86946b4080ba5749df84cc32717442b4bcdbc442448a7a4d36eb3e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.69/hoist-0.1.69-linux-arm64.tar.gz"
      sha256 "dbebb3e9fd9d63bb75d3914a9a1cafb3675011ad6b82da32a06ac513cabe810c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.69/hoist-0.1.69-linux-x86_64.tar.gz"
      sha256 "fba6741f559780a36a82329cd5516ec484edcd4279aaeda8a1534277d13f64d5"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
