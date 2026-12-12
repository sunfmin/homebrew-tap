class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.105"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.105/lightbox-0.1.105-macos-universal.tar.gz"
    sha256 "138db549414f2e22c7fa27e5fe782bb716f2cabb7d7d353018187d173521c280"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.105/lightbox-0.1.105-linux-arm64.tar.gz"
      sha256 "33a129f3da7a85020e4ecbf47f1162d928bcf2cd025ea459ca43cc3b5b656b97"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.105/lightbox-0.1.105-linux-x86_64.tar.gz"
      sha256 "4db54c97f8dbb6a70cbe72fd68a3c11a176092a3b67716f17408158763eaf6a7"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
