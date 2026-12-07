class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.35"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.35/frictionfit-0.1.35-macos-universal.tar.gz"
    sha256 "c3730a4b61875f886ca5b9c3a3d11677b46621116cb5694ddfa77a118553de15"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.35/frictionfit-0.1.35-linux-arm64.tar.gz"
      sha256 "b0663dfc8f3c5d7cf22ff13f9b569eb2c4672656100a7e89b47ce6c203ab7ea9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.35/frictionfit-0.1.35-linux-x86_64.tar.gz"
      sha256 "a454f67cb30e7e0b4bd24b3442b7d886b016e88d827abd35a2d629ef2b51d499"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
