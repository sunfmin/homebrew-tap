class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.32"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.32/frictionfit-0.1.32-macos-universal.tar.gz"
    sha256 "45899f436995d3905507dd015c8b2a82988b062ca32849147cc145fda56a59b1"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.32/frictionfit-0.1.32-linux-arm64.tar.gz"
      sha256 "beadd9a14184e636245b3d1007fc83dcd793be4614ff3d46597048dd7254c5c7"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.32/frictionfit-0.1.32-linux-x86_64.tar.gz"
      sha256 "95f1b8a9ff6cc0f3e1e91a4ed02fbac19d09d954b5a13547ec5e60287841219a"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
