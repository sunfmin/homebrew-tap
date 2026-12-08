class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.60"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.60/frictionfit-0.1.60-macos-universal.tar.gz"
    sha256 "6a81a92f550a28c2e457951f64a76527668a39a0b11d69b9e4dae935fccdcb2b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.60/frictionfit-0.1.60-linux-arm64.tar.gz"
      sha256 "f2310850860c6173201d103ca87df63bd5f796769ff959a6119e5a6fe3790522"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.60/frictionfit-0.1.60-linux-x86_64.tar.gz"
      sha256 "797f89a614aaf0d0b113556ce07407d7327ed9a983c82a2f8f2073c1f5e7e88d"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
