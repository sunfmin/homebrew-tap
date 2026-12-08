class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.64"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.64/hoist-0.1.64-macos-universal.tar.gz"
    sha256 "fcb1bf7d2d256053e53147d7f28d68e0000a5b3afd65c5c5bcd7aabee618db33"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.64/hoist-0.1.64-linux-arm64.tar.gz"
      sha256 "214da3497d4b40e3d4e820e5e924c6b326883ba60b5475977137f444d4a85b00"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.64/hoist-0.1.64-linux-x86_64.tar.gz"
      sha256 "1383fe6e79310de21b37f2c0709e801a286957419d506e6d063a003e740575bd"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
