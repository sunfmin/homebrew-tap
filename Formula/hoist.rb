class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.46"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.46/hoist-0.1.46-macos-universal.tar.gz"
    sha256 "03eef94d28adc17fd7e986eb85e9e03c9ebf358f8b397ce7782d7002de99c6bc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.46/hoist-0.1.46-linux-arm64.tar.gz"
      sha256 "f5ad370824d499bee8ec425f9d10a07b3c95b201057edfd9c077b981553c2f39"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.46/hoist-0.1.46-linux-x86_64.tar.gz"
      sha256 "196a01288363b580b56ea76be28f88fcd1b3237c8cb3c587f08f29542e73df9f"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
