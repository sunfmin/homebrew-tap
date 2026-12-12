class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.80"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.80/frictionfit-0.1.80-macos-universal.tar.gz"
    sha256 "9db710e1ecee1f417eb5f0ac4a1babdcff37f6443089cb880d9f57ba973ab825"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.80/frictionfit-0.1.80-linux-arm64.tar.gz"
      sha256 "29dc2482af71bc1e9d18f78fe5e613281eb4184318bf19646af9fd67c8340c13"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.80/frictionfit-0.1.80-linux-x86_64.tar.gz"
      sha256 "166ff703b2d92eb309e87ab15b6f058348c02b560e3a91a6d6837d4ead271cbe"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
