class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.72"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.72/hoist-0.1.72-macos-universal.tar.gz"
    sha256 "f681575b0fd24d05d7ad74a0f874cd576dac6e0381b54d82b3851d2037c9ae2a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.72/hoist-0.1.72-linux-arm64.tar.gz"
      sha256 "929e820706aef0c91b13a1866248f3964d98c460cbc37c69c9e6359767c6f06b"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.72/hoist-0.1.72-linux-x86_64.tar.gz"
      sha256 "35b2ee5ecb144830517a952a9bfef358dd905f660d4e952385fcf5bad7376782"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
