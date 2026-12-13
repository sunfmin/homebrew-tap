class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.93"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.93/frictionfit-0.1.93-macos-universal.tar.gz"
    sha256 "a19fea3f88436cd6ddfca75d6aed2c97f90c8664ddbab5619908d4fd48fe2fca"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.93/frictionfit-0.1.93-linux-arm64.tar.gz"
      sha256 "0db8f03da2f93836ca9278763ba0bf55a1e95d1f05959a0f5020b7c5c4eb8c98"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.93/frictionfit-0.1.93-linux-x86_64.tar.gz"
      sha256 "83170c584f3042953fc1b764716f076737a75c421320690681d2e1589bc2500c"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
