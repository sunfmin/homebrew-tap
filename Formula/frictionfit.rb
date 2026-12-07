class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.38"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.38/frictionfit-0.1.38-macos-universal.tar.gz"
    sha256 "8742427a34a840a89886c1ce0c8bbff12bb352f7ca6bbc037df54e4bf3d72238"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.38/frictionfit-0.1.38-linux-arm64.tar.gz"
      sha256 "319828db5d027cee8300d4689960346a31fe37be0908db7a90e42d31e7784d79"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.38/frictionfit-0.1.38-linux-x86_64.tar.gz"
      sha256 "d6246fe094058b8515b2d40f1c903bc7f61e7107afe9f85df58c0b1c5e8985ca"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
