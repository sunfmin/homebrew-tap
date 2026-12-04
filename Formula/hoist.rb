class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.1"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.1/hoist-0.1.1-macos-universal.tar.gz"
    sha256 "b536a924fb54651402ab82c3f1d5053ad3cc515c47d477f04119daceb3705ff1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.1/hoist-0.1.1-linux-arm64.tar.gz"
      sha256 "cf6fc6b428ed1efeffdcea6b848da401a9372d8455bc98c1d3a6cdd91f48a37f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.1/hoist-0.1.1-linux-x86_64.tar.gz"
      sha256 "35d0e59e2f9062186e15cb85b7642593171615af8a6b91267575175e244b1aa1"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
