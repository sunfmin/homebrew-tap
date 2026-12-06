class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.24"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.24/lightbox-0.1.24-macos-universal.tar.gz"
    sha256 "5cc2e32643226cc188d442e981347786edc686a3466c0b3ae4c93782ebb6123d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.24/lightbox-0.1.24-linux-arm64.tar.gz"
      sha256 "d2fa682ccdfb6304d8a54f32e7f5d4ac03918a98c450d21cc2bc6f0dbc6232df"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.24/lightbox-0.1.24-linux-x86_64.tar.gz"
      sha256 "a1309206c95e63a64aadb2ebdcf8f6868dbffb1b6a87a4e3df4afbd9e7cf99c3"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
