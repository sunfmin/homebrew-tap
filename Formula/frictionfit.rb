class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.57"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.57/frictionfit-0.1.57-macos-universal.tar.gz"
    sha256 "97c82e2c024cc5e4187978dd56617d29a9b619a8e14833028140f0008fa6edd2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.57/frictionfit-0.1.57-linux-arm64.tar.gz"
      sha256 "46abbcba90d9a6829e784f167cdc42c3248954c96222d39292c4c89ff46919c3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.57/frictionfit-0.1.57-linux-x86_64.tar.gz"
      sha256 "d6493c5cd1d0aed34333ab8eb597aff4006fb57ed0d73850310bc1f863ca7d15"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
