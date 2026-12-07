class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.48"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.48/hoist-0.1.48-macos-universal.tar.gz"
    sha256 "7ec075daddaf55701650c338f7c3de9d0b886b325095853dff956636e312babb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.48/hoist-0.1.48-linux-arm64.tar.gz"
      sha256 "71a0a7b1544c521df3751284d325bd91dbce7724c0a7f3e66b3cb3edefbf0d75"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.48/hoist-0.1.48-linux-x86_64.tar.gz"
      sha256 "1130ec38c337cbd6bc4a39fc02623cf64dbca55a1528e93db82693cd571af84f"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
