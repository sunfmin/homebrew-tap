class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.0"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.0/frictionfit-0.1.0-macos-universal.tar.gz"
    sha256 "691473fd626675832ba0d74aa7145f3293c26417f1ed56c58a122f0e796528d4"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.0/frictionfit-0.1.0-linux-arm64.tar.gz"
      sha256 "fe26ddda989524b1919a9c8691ca3e748e702ed1a48efa89ef5dae451b0abb78"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.0/frictionfit-0.1.0-linux-x86_64.tar.gz"
      sha256 "34137e1305c14cc98c3097667c24e28f8e56143611321ddbf4108f80e4c039bf"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
