class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.112"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.112/lightbox-0.1.112-macos-universal.tar.gz"
    sha256 "e8d438db2c4dc99aeabad312c063d64a817e3db507b9b4e33784c30bf8b3920a"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.112/lightbox-0.1.112-linux-arm64.tar.gz"
      sha256 "9e8cc3be4cf6a76ea66f364833b5b12ad248c685de33bb6451615cbe438676ce"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.112/lightbox-0.1.112-linux-x86_64.tar.gz"
      sha256 "0272c6408441a2a62183497e7a7cb85acdd0c34a6fe8c3f4fe5ba0e581d2367c"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
