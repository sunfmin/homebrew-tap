class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.32"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.32/hoist-0.1.32-macos-universal.tar.gz"
    sha256 "93f8f0c87ef29c5d5dd74e90d6e6f69cdcc76b4cf58dd695b1bd66477cff1970"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.32/hoist-0.1.32-linux-arm64.tar.gz"
      sha256 "2bf14c9dcd60b3d4e0a19891d1ea64cf4ca9bd22c8c1d597560a48680211d662"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.32/hoist-0.1.32-linux-x86_64.tar.gz"
      sha256 "1e6166043c0a12f0bf86b73d08cf721b10cfc26a648b9f13062bfaaaeb273db5"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
