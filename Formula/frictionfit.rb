class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.26"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.26/frictionfit-0.1.26-macos-universal.tar.gz"
    sha256 "ba952f26aa34354d87185d21edea9a483fa793ef71682a262a2903a22f71519d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.26/frictionfit-0.1.26-linux-arm64.tar.gz"
      sha256 "5f7c152aa021b66ce881ca4543ef7233ea98c1e131d2617f1553c7b1e9b41c93"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.26/frictionfit-0.1.26-linux-x86_64.tar.gz"
      sha256 "7bdc714e8b5b378d82f11a3224e76f64bea60be8de4891697b4d2ebc1e3b1b07"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
