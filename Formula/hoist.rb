class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.29"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.29/hoist-0.1.29-macos-universal.tar.gz"
    sha256 "f57629831f36ce3028b4a595a23b5e39c7e68f44df08b3ca5ba4755b07867151"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.29/hoist-0.1.29-linux-arm64.tar.gz"
      sha256 "c9c604a0fcae690160668330f43f8e9df28a8ce0c0c2d04a3de12d6eff2cb8c5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.29/hoist-0.1.29-linux-x86_64.tar.gz"
      sha256 "499a810401eef5d80110e684795fb350db73441ecd3c25c3117f01068b20d27c"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
