class Hoist < Formula
  desc "The hoist binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/hoist"
  version "0.1.45"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.45/hoist-0.1.45-macos-universal.tar.gz"
    sha256 "0d570f3f3745e7e71227f9289c333c5966f52eb60efaf168572eb0fe8d93b3b4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.45/hoist-0.1.45-linux-arm64.tar.gz"
      sha256 "94a78239992efe93eddd80f5db7a9234ce708508bdd2214c01a8c5a6fd9c8797"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/hoist-v0.1.45/hoist-0.1.45-linux-x86_64.tar.gz"
      sha256 "a7c6a1eb36ec12edb86f8ec905ca55c5b7aa5be079b4ae8cbd794d9c635d54ad"
    end
  end

  def install
    bin.install "hoist"
  end

  test do
    assert_equal "hoist #{version}", shell_output("#{bin}/hoist --version").strip
  end
end
