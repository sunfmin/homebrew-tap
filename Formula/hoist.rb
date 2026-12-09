class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.70"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.70/hoist-0.1.70-macos-universal.tar.gz"
    sha256 "34b940db99b3632c1596411099250c9025cd166f3de94af1c5b69abf1367af5c"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.70/hoist-0.1.70-linux-arm64.tar.gz"
      sha256 "69b261406b19e187629328de710a073a4e60f21a4d3004fc58fcddf9307177e6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.70/hoist-0.1.70-linux-x86_64.tar.gz"
      sha256 "d1361acd47d7e80159b7278a829ac2955b846078e4b4374f3139b568c44b231b"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
