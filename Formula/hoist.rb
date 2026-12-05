class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.20"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.20/hoist-0.1.20-macos-universal.tar.gz"
    sha256 "2531a02a28bd93ebc0e582584e10241f4b642f0f8db2a780284e77320395dc84"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.20/hoist-0.1.20-linux-arm64.tar.gz"
      sha256 "7066bd12569aa08d01e4a6e713a3832e65a7610427d2cdbe95d4324b861d69de"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.20/hoist-0.1.20-linux-x86_64.tar.gz"
      sha256 "ba68152c035eb434092f5ecda81dbd53e1942c12c4e5212bf3fe754b2db711e4"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
