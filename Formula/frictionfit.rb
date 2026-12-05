class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.9"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.9/frictionfit-0.1.9-macos-universal.tar.gz"
    sha256 "6ccfa5f4fd836dd2d96244a696cb2f736db4633c6d151dfb0df89049bc9bb7ff"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.9/frictionfit-0.1.9-linux-arm64.tar.gz"
      sha256 "5b87c8dafc451a83212ca2ab69a0181688eb14f3c5cb607a06fca9469b15411c"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.9/frictionfit-0.1.9-linux-x86_64.tar.gz"
      sha256 "f4196cbb581109535608d3677f3c8f5e1eab8635dcd841f065b1a23f6f3c1336"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
