class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.27"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.27/hoist-0.1.27-macos-universal.tar.gz"
    sha256 "0eb5716abeb636ccd2a48779ea72861b01eb0fb9279c0df41ae9a6bc63c74a39"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.27/hoist-0.1.27-linux-arm64.tar.gz"
      sha256 "d4a66b5e16a40cb96a96d11c488d09615edda08c90b681152872a173ed545c91"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.27/hoist-0.1.27-linux-x86_64.tar.gz"
      sha256 "5e48354d443a87dd25d73d74ee793f7f609503b0e60a1fac1658cf08227c9214"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
