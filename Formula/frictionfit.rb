class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.46"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.46/frictionfit-0.1.46-macos-universal.tar.gz"
    sha256 "c386b9c426bf8d98e47d48f1d175b7468deecaf7ae491c87b1d4a54a90d8ce92"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.46/frictionfit-0.1.46-linux-arm64.tar.gz"
      sha256 "2c474bafac7cbca82d7ae2d251ea450af094508a9dd9aa1eff46c2b06bed621e"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.46/frictionfit-0.1.46-linux-x86_64.tar.gz"
      sha256 "ee7b9f31f3d067936135088f6c646c4172f21d6a722d0d4c774e86295d8de915"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
