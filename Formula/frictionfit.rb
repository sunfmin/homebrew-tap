class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.89"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.89/frictionfit-0.1.89-macos-universal.tar.gz"
    sha256 "530a178f36b8348c8767dc667e90b8d2452806c1a42e9dbd514f6671ce37f6e1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.89/frictionfit-0.1.89-linux-arm64.tar.gz"
      sha256 "940340c042da9cd1b1cf25f0b46a299b61aca29456706c9f3072b6572d1136ce"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.89/frictionfit-0.1.89-linux-x86_64.tar.gz"
      sha256 "32c44a911327c2bf00ff625f66a60df2c7efb3f5d13aaaccd2d140f4eb6b6a6b"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
