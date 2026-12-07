class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.40"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.40/frictionfit-0.1.40-macos-universal.tar.gz"
    sha256 "d73b37d38656a4abd6a0e20cd3585fbff82b2910c2cf4d90a368710c8ab2fe9a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.40/frictionfit-0.1.40-linux-arm64.tar.gz"
      sha256 "23a9e808fee35349f66bbe2323b8573ca47778eff4fa6b679c10dc731d2bf312"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.40/frictionfit-0.1.40-linux-x86_64.tar.gz"
      sha256 "f0e12ebdef7f303828bd2264746adc309c1473c6fdbc6f4ef08f2096518c4326"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
