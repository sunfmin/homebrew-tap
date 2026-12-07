class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.43"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.43/hoist-0.1.43-macos-universal.tar.gz"
    sha256 "eccb69fcd3e069fafb8c62ba19560c5e4af84edbcb989756b59a63a75baea616"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.43/hoist-0.1.43-linux-arm64.tar.gz"
      sha256 "87ed2cd30cd768ce398b0612e67179eff72ef69a6adf727f642883cf0ba604fe"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.43/hoist-0.1.43-linux-x86_64.tar.gz"
      sha256 "aac2d08f2bc7e318b6fe28b44a14768ccc9716c402c4673c03b85f3d5b3c8ce2"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
