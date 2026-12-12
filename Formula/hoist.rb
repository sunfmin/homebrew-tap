class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.85"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.85/hoist-0.1.85-macos-universal.tar.gz"
    sha256 "ebcb97bac13e50824e7c25f3ea43d0b8f747f8631856764f1456dca58f411a17"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.85/hoist-0.1.85-linux-arm64.tar.gz"
      sha256 "13b9e6a67417fdd60ddf95979f660e50f44d59ac2390991ef77c5eeafc8618b1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.85/hoist-0.1.85-linux-x86_64.tar.gz"
      sha256 "639414f831075afae8d9267064acb15d354116a24e6fc86ac2d23b4def28499d"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
