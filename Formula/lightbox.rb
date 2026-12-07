class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.43"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.43/lightbox-0.1.43-macos-universal.tar.gz"
    sha256 "85fe3ed6efd112add0907b1f0f7545fc7bf44e488896ba2c90aedae3404d687a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.43/lightbox-0.1.43-linux-arm64.tar.gz"
      sha256 "21053e6f3d0b1628f91ee5d7867bfb30878cc24dcddfb80fdb3549a9453e45bc"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.43/lightbox-0.1.43-linux-x86_64.tar.gz"
      sha256 "f218e2877d9821ab1ba30b340be2dbacd63e5241eafc4639b9bebfd4331e33ce"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
