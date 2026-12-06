class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.14"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.14/frictionfit-0.1.14-macos-universal.tar.gz"
    sha256 "43cdf0fc617b5cd0d1a0eeabf8bf4aae2fef1c116acbb1a0c5c333573849cafc"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.14/frictionfit-0.1.14-linux-arm64.tar.gz"
      sha256 "d9fd1103369440fcda5446c3e354871601c17800b7a37b1cdd0047105972ea21"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.14/frictionfit-0.1.14-linux-x86_64.tar.gz"
      sha256 "89495b70c994ed872676df3fc384c0364aaec0415fcac4b704f3faa66d6836ea"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
