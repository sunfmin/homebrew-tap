class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.82"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.82/frictionfit-0.1.82-macos-universal.tar.gz"
    sha256 "92fd49ea2476b1696f6e0c492c090246cb1fa11e9c6a32089632cfd31796fa85"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.82/frictionfit-0.1.82-linux-arm64.tar.gz"
      sha256 "6793ede316967143fc70e89e4d0961164bafcb8047d96b2b9965183374edecee"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.82/frictionfit-0.1.82-linux-x86_64.tar.gz"
      sha256 "133d621dd012ea4b0f9898be212e968dc10498f944591e097080117f4b680ee7"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
