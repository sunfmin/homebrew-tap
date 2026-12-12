class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.86"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.86/frictionfit-0.1.86-macos-universal.tar.gz"
    sha256 "ed223eb5381398add74b18da5508a6fff0999a1595fa74e55c659c022efa5ecb"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.86/frictionfit-0.1.86-linux-arm64.tar.gz"
      sha256 "aaba57975314ee6e04d208805a942e34f0a265e0f87d004432ea98ae129e9d15"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.86/frictionfit-0.1.86-linux-x86_64.tar.gz"
      sha256 "215d032fb14f06a0439d7f2ecfc70e047a0b9b73d6f5516c70b03a9072c1f021"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
