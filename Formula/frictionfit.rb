class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.83"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.83/frictionfit-0.1.83-macos-universal.tar.gz"
    sha256 "1f35c0dc4230e23e7048aae8291c973db3214d7d0e7a4625b24ca27819fa26ff"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.83/frictionfit-0.1.83-linux-arm64.tar.gz"
      sha256 "b71f7d615ad6329b04db0f1b8ea70509ff06cd6ac8c971ba710ab35321840320"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.83/frictionfit-0.1.83-linux-x86_64.tar.gz"
      sha256 "9cbfdbe3249ad68ff6241f83e0c5559ee4e72761061284c0be12ded9c4defeb1"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
