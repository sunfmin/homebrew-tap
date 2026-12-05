class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.2"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.2/lightbox-0.1.2-macos-universal.tar.gz"
    sha256 "78610fa5b6c0ca3a6164c1d7cfc14b3acebe2c45075a433b27e6a028ed94e325"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.2/lightbox-0.1.2-linux-arm64.tar.gz"
      sha256 "4bd16e64ac05c3abcd68d09c362b44841cde4527fe129bc21f498988ffa4baab"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.2/lightbox-0.1.2-linux-x86_64.tar.gz"
      sha256 "775e51ab1217457d2e4fc3d045018ab1d526bee2a5c4c63cb3c47dac94ca3e94"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
