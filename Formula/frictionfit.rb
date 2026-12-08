class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.54"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.54/frictionfit-0.1.54-macos-universal.tar.gz"
    sha256 "28d27682f446bd07f5cd50058787a2fec03d4eb6db3991bb684c3bf6cff6df6b"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.54/frictionfit-0.1.54-linux-arm64.tar.gz"
      sha256 "e8bd5f22ba9ac178e0eea6e1266e17a357d0f8ed79ddc1bfb0ebbe7c305dd80f"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.54/frictionfit-0.1.54-linux-x86_64.tar.gz"
      sha256 "fa8f5f4518e6589260070adbfbacb2bab87c460ebc83aed4cecc574a3bcce7ad"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
