class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.80"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.80/lightbox-0.1.80-macos-universal.tar.gz"
    sha256 "b8a25ff4790374974b20e9e6c1de48790db0f4ce935c8e512fdc518105e36da2"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.80/lightbox-0.1.80-linux-arm64.tar.gz"
      sha256 "5d4f8e23d476ac6b3256111c54ca4465b50a2a4f2e11bc65305dd638559251d3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.80/lightbox-0.1.80-linux-x86_64.tar.gz"
      sha256 "bf5535ff5cf1a22306f4f45dc6ad62e7963f2d279d840eedc6464ddc0f6e95c8"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
