class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.0"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.0/lightbox-0.1.0-macos-universal.tar.gz"
    sha256 "ecf7a1ab8b2de279b28c532b85f03def5e3e3f548db5c8331f39163d819b1276"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.0/lightbox-0.1.0-linux-arm64.tar.gz"
      sha256 "5ec35c40b595fcc3d363f30ee36f47dbd1d0759c5b732af96c237c09a7bd6281"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.0/lightbox-0.1.0-linux-x86_64.tar.gz"
      sha256 "41d9bae26a3b7bf3607d08fcf97a716db369b636c2f8798901f405569cb56e13"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
