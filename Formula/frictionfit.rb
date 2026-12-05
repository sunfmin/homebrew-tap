class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.12"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.12/frictionfit-0.1.12-macos-universal.tar.gz"
    sha256 "e0a62e41532138acbb09353696a610214318a6bdfa0296df28cd5ee82d53ecd0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.12/frictionfit-0.1.12-linux-arm64.tar.gz"
      sha256 "daa051ac0a2889bfd78d1e91c66757c0cc95f9561e99012e53af1df27a46fa52"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.12/frictionfit-0.1.12-linux-x86_64.tar.gz"
      sha256 "e6390336d9865cf12cac717e51b105ac36e61d0a2b12f65eb7034f441f1eff2b"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
