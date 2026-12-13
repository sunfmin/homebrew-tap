class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.93"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.93/hoist-0.1.93-macos-universal.tar.gz"
    sha256 "598a3872da72cd61b5eb5a44cb223e3bc2f496f842aceac6b5d6c478117570c1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.93/hoist-0.1.93-linux-arm64.tar.gz"
      sha256 "67e3f2d9778648e91b8cd74052a415cb2e4573703af19f1d6a4b15d4a9d440de"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.93/hoist-0.1.93-linux-x86_64.tar.gz"
      sha256 "9eb525e2b56c885a4c5e09ac62d4519f06318ef2baf106e875e6ec90d8e59b1e"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
