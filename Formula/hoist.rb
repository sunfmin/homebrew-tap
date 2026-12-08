class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.57"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.57/hoist-0.1.57-macos-universal.tar.gz"
    sha256 "3c634957a3edd2027bbfbcb55a4c1c799bccc533c56d3e1097c4de97601c6e0d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.57/hoist-0.1.57-linux-arm64.tar.gz"
      sha256 "bc2a74c94ff3e2e63684cdc24c388ca64a1c703a1b5c254f98e0512230c51e86"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.57/hoist-0.1.57-linux-x86_64.tar.gz"
      sha256 "51a540a221c809ac658e28794853d2e7234b1188abdc3a9ee387f8b493df47fc"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
