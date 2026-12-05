class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.13"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.13/hoist-0.1.13-macos-universal.tar.gz"
    sha256 "70fd6382e842bc3f8a779070558f394fac8e892e275188db0d355c2fddbf8fb1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.13/hoist-0.1.13-linux-arm64.tar.gz"
      sha256 "be133a80672cca1807018468f3f3ff6dab5f899a7b0668f768b627e2e33912b8"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.13/hoist-0.1.13-linux-x86_64.tar.gz"
      sha256 "a88c8a6689aa85a6d84e0012204be8ee9f07a54d868805ad960805a6f3faf375"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
