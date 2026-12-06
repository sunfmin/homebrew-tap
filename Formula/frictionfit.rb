class Frictionfit < Formula
  desc "The frictionfit binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/frictionfit"
  version "0.1.15"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.15/frictionfit-0.1.15-macos-universal.tar.gz"
    sha256 "b2ffb520407da04f8a59b3831d40b8c299ef57a0665c42aa7a325b1498a2bb84"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.15/frictionfit-0.1.15-linux-arm64.tar.gz"
      sha256 "095b940061bad531d986634383cc9846a56bbe1e22912b7c3208cba6eb4f0bc2"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/frictionfit-v0.1.15/frictionfit-0.1.15-linux-x86_64.tar.gz"
      sha256 "d2ff16c29c464446e7bfd7cc9837db92e2627cc56829d30c95e67fea68869c76"
    end
  end

  def install
    bin.install "frictionfit"
  end

  test do
    assert_equal "frictionfit #{version}", shell_output("#{bin}/frictionfit --version").strip
  end
end
