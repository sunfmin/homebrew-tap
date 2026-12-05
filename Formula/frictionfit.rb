class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.13"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.13/frictionfit-0.1.13-macos-universal.tar.gz"
    sha256 "3e97fae460bed16c93a59ed21e67e74f81b2c0b9a1604f495ff5260aeae57198"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.13/frictionfit-0.1.13-linux-arm64.tar.gz"
      sha256 "9a35cecc74d5639e6a3c8e5444a7d04ba2e0c4ac8ea243df65c217f12b55c800"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.13/frictionfit-0.1.13-linux-x86_64.tar.gz"
      sha256 "d66afe5a580e7b4731dbdd240dd84c063bf737edf9b3818a87876c3edce9e573"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
