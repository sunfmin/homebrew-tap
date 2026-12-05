class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.16"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.16/hoist-0.1.16-macos-universal.tar.gz"
    sha256 "a0a7758e22e35f0403ea01d2b08482423a557697e34aa458b1abfce2378aed8f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.16/hoist-0.1.16-linux-arm64.tar.gz"
      sha256 "092accff9d1d61f5e5170a961712a75773eabb2724888786fa8b0f00e45ecd11"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.16/hoist-0.1.16-linux-x86_64.tar.gz"
      sha256 "e4ffcb91e177b1cc9afa0443a4d1c4fcf3910ad5f8d6f863bb366162c06d8281"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
