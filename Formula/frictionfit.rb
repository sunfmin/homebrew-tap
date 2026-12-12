class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.79"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.79/frictionfit-0.1.79-macos-universal.tar.gz"
    sha256 "ab09541d32e3e8e332b9c1f4e9f9be913539ac1a40ceee09a5a108006d90b41a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.79/frictionfit-0.1.79-linux-arm64.tar.gz"
      sha256 "ebb28929f2dccf08e4c0a1a7af5c55d0747941803f6735e5e0a6450085b2c923"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.79/frictionfit-0.1.79-linux-x86_64.tar.gz"
      sha256 "dc6bc5cca021f2f5dd7a4ef29b83e5515c40bfcbb894b46f3e17839af36aaee7"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
