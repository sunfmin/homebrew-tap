class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.6"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.6/frictionfit-0.1.6-macos-universal.tar.gz"
    sha256 "d5a0c2c9c938c51645d22b2be807a6d8318bb90fbbbb6884642daab7974d66b3"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.6/frictionfit-0.1.6-linux-arm64.tar.gz"
      sha256 "8f6df981079ea91c5fe558c9b9ece858b9f1fe508aad6ecf9f144d415d5eb58f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.6/frictionfit-0.1.6-linux-x86_64.tar.gz"
      sha256 "e335e966f084660963a7775f412805560114d47c70c15b419fe16ee761170851"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
