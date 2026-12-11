class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.69"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.69/frictionfit-0.1.69-macos-universal.tar.gz"
    sha256 "009491d44be36db354d5cb2a603597a3cc4901dcfa682d730ce0b65e3914b781"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.69/frictionfit-0.1.69-linux-arm64.tar.gz"
      sha256 "e441c95d76902822bb27220836d39b4baf7f991c45d4ec2e26a0d3f1e24560c6"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.69/frictionfit-0.1.69-linux-x86_64.tar.gz"
      sha256 "de13803a92a1fb27fefc418297020f940d5e1ecd09efd7e18a82bf2d6565f293"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
