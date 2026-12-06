class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.18"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.18/frictionfit-0.1.18-macos-universal.tar.gz"
    sha256 "2e1cf90a1322293a38c00142be311c38c7e06c94c37795134aee607cbbda9d3e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.18/frictionfit-0.1.18-linux-arm64.tar.gz"
      sha256 "03aef12bddd75198030ad9b6423538b9c9ee584b66bd4eed4927393f1315f8c2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.18/frictionfit-0.1.18-linux-x86_64.tar.gz"
      sha256 "4bf80c20200558b2548b076ed3c6a85ae2947ad9b153d8dd61b89bd8b300876e"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
