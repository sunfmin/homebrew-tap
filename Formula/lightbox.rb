class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.85"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.85/lightbox-0.1.85-macos-universal.tar.gz"
    sha256 "527853bcfb7af5d9d00e08628db5ab33d370077a8435b14371eb420879142bcd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.85/lightbox-0.1.85-linux-arm64.tar.gz"
      sha256 "7906b1b1ad2a0b01f7a0ab6ad5397026c7964fe835f0831cf61f37e109b78465"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.85/lightbox-0.1.85-linux-x86_64.tar.gz"
      sha256 "06936edba3be5677921d92f8476cc177b5114ac63456253ede3f270014757cea"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
