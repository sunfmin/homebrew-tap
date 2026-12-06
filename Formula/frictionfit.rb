class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.19"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.19/frictionfit-0.1.19-macos-universal.tar.gz"
    sha256 "132239dfbef2256fab428c2250313a69ccec682989e3660690b91f10c3d21f13"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.19/frictionfit-0.1.19-linux-arm64.tar.gz"
      sha256 "36e45d59cbd0462caba756b37fe1484327fd023b0854155e8881ceae1bff417a"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.19/frictionfit-0.1.19-linux-x86_64.tar.gz"
      sha256 "aa1eb42d346fc4a08396bc9aa31394d30449d5f9145f689fecd41e52d42a6508"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
