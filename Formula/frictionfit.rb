class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.62"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.62/frictionfit-0.1.62-macos-universal.tar.gz"
    sha256 "5f1c9b434efbe8a324e195984c89f765d07eac20ec3361246338a05e281636de"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.62/frictionfit-0.1.62-linux-arm64.tar.gz"
      sha256 "08db921a0d6f1047e7fe03bff536789fc193c5a608bcd0b2c7cd965e95a6baa0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.62/frictionfit-0.1.62-linux-x86_64.tar.gz"
      sha256 "e0bf5ddea9ce86b79a857063af607a2e01e4646ae260c7ed1256bceadbc8eb0d"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
