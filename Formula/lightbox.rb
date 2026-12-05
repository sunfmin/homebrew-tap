class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.12"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.12/lightbox-0.1.12-macos-universal.tar.gz"
    sha256 "afa2a8d4399a5922726e01e6a9416b2556e9eccac1e681f153b4a58bf2ac5301"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.12/lightbox-0.1.12-linux-arm64.tar.gz"
      sha256 "ffda3c909cc6f29820aec1491e4cb56b5055590306399746ae4cc2f3a30868d0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.12/lightbox-0.1.12-linux-x86_64.tar.gz"
      sha256 "793a639565b8eb4cc7833d0a2b366a6720bc63080a19eaf40bfa2a57238470d2"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
