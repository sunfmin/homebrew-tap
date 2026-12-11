class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.75"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.75/frictionfit-0.1.75-macos-universal.tar.gz"
    sha256 "8cc8d8a7c68d09ae6875191840762ead3eaafc3cfc62921e17a67b5d3f3e25f5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.75/frictionfit-0.1.75-linux-arm64.tar.gz"
      sha256 "d3341f4dd7243ea7585dc26313f9c989f7feb6d362a32beeba7082cf83f38677"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.75/frictionfit-0.1.75-linux-x86_64.tar.gz"
      sha256 "b1df7a00d179ece4058cb1695b6f535b7ee19d938631277b28ba158c6750682b"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
