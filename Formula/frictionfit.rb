class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.81"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.81/frictionfit-0.1.81-macos-universal.tar.gz"
    sha256 "ae535c37b0efa199bba93d4d676995b24bf8951fc6f7c99397f647af2eb4c203"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.81/frictionfit-0.1.81-linux-arm64.tar.gz"
      sha256 "14367969924bd6771e24f72f802549671c7ff8356012417ee73c1259a247096a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.81/frictionfit-0.1.81-linux-x86_64.tar.gz"
      sha256 "c8631ebed51d2da642f055111ad1f1f065c8dc2f54ac9fe9096399c2ce50d05e"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
