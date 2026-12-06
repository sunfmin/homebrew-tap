class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.22"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.22/hoist-0.1.22-macos-universal.tar.gz"
    sha256 "7b39149724ad262844dded03666d7fd8eb7284fd886404c5549878835587cf21"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.22/hoist-0.1.22-linux-arm64.tar.gz"
      sha256 "062f5ff3ea699bedd4b99227379b2e367cb06eed6524c9cc4fc10429cc976688"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.22/hoist-0.1.22-linux-x86_64.tar.gz"
      sha256 "6da355d6a60d491f570b0517d5cd583cf0952bd1ac33bc094ed2a5035dd0a958"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
