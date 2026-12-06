class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.17"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.17/frictionfit-0.1.17-macos-universal.tar.gz"
    sha256 "e310dccc3a6ddb3ab4ad0247e6ae1bcb892a714b65d8be847547fee18176b8b0"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.17/frictionfit-0.1.17-linux-arm64.tar.gz"
      sha256 "0ed3975bdbf8b0da6abd354dbc75830bbf57e0030c64f84686135c9b384c2e36"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.17/frictionfit-0.1.17-linux-x86_64.tar.gz"
      sha256 "e36b6ae1d141b07fdc224288f6568c8bd3bdc85edbf0965f3162c8c92933c0a0"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
