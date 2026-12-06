class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.23"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.23/frictionfit-0.1.23-macos-universal.tar.gz"
    sha256 "d9f423594728bf23eee5f1607d605a949f552f20844c244a1b5227c48f3e636d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.23/frictionfit-0.1.23-linux-arm64.tar.gz"
      sha256 "9034bc07e167c82ebed6e3381ba78557bfea0586b5a9a0f23ea44881c390b10e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.23/frictionfit-0.1.23-linux-x86_64.tar.gz"
      sha256 "c7a2fecc20442a4c1cb46008db70cda273749b97aa200fd69e4d95ba2499ee7a"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
