class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.53"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.53/hoist-0.1.53-macos-universal.tar.gz"
    sha256 "225b69719ef84cd5d31bb20ad43b7d86c7f36666546d9717f346617e28c40fec"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.53/hoist-0.1.53-linux-arm64.tar.gz"
      sha256 "abd813a29ace86f1dc8853f6ac271c3e623903e779943a4bc1a8a75d674945ed"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.53/hoist-0.1.53-linux-x86_64.tar.gz"
      sha256 "b03186ca9cdb0a4e28dec0d7aabd8110295a5a55134ddbeaa584f625ac9c7916"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
