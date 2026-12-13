class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.96"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.96/frictionfit-0.1.96-macos-universal.tar.gz"
    sha256 "a9af09ea6bdbe72fa5f8c638126928e6f1cbd616791eae7a0488ffb08c555866"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.96/frictionfit-0.1.96-linux-arm64.tar.gz"
      sha256 "52b083718411adcd589569831e4c4619f7dbe0d1cfa4c799829e1d8b0994c3f5"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.96/frictionfit-0.1.96-linux-x86_64.tar.gz"
      sha256 "8b03d10a1f70d2e1da3923f09d3c1204ae426bd2aa76fa97bf5d1d7399c5dae0"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
