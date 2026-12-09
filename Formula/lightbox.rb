class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.76"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.76/lightbox-0.1.76-macos-universal.tar.gz"
    sha256 "19368cafd460e3596681c37fb051ae29444b36e7dd8f44a3e6c361c3d305a2cf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.76/lightbox-0.1.76-linux-arm64.tar.gz"
      sha256 "9a4c31fcdf9486fb3a146c6629352a0885860de8710278f7d6964a5c6a30f031"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.76/lightbox-0.1.76-linux-x86_64.tar.gz"
      sha256 "ab805e0bd3e59ef2eec4ee791bd57369af92a3256d63b77b3f280d84e98149a5"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
