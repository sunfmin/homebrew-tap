class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.95"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.95/lightbox-0.1.95-macos-universal.tar.gz"
    sha256 "ad37c77f3d34bb35b3394a578d99bd5f4756318fe1951aff6ecb643f5c0b8359"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.95/lightbox-0.1.95-linux-arm64.tar.gz"
      sha256 "615d6b6cdba38029429124ebcd086f6359e316fdc495a003f69029afaf753eea"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.95/lightbox-0.1.95-linux-x86_64.tar.gz"
      sha256 "79dc47c8ed97ac3ffe53beec5c8b7dcef3e5aabdb2daea356ee54f607e30f44d"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
