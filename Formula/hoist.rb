class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.50"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.50/hoist-0.1.50-macos-universal.tar.gz"
    sha256 "b4743da8f8629c8d68fe15e21814972b3ab3c453520bb5f0c5fe459dd5aa2fb5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.50/hoist-0.1.50-linux-arm64.tar.gz"
      sha256 "837d03363f8705679e848661efeb657fc02474969da5ec8965746e2d27cef782"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.50/hoist-0.1.50-linux-x86_64.tar.gz"
      sha256 "7b5acee88b338632739052f41c899b89176e33aeeeb36e347685a6324c1eb98f"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
