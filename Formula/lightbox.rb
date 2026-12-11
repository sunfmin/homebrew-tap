class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.88"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.88/lightbox-0.1.88-macos-universal.tar.gz"
    sha256 "87cf1dc70f6eddde0f87b22f92976e1a4844f1c0fce6eef2df9a2300d86f1c14"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.88/lightbox-0.1.88-linux-arm64.tar.gz"
      sha256 "5199f96fcfe07802cbd9c26aa5d571e3b8d0cf7c6a15671b741e83815de95f06"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.88/lightbox-0.1.88-linux-x86_64.tar.gz"
      sha256 "28cfd7f5d0ba31985620f21c30e80b70c0244e6977a3b83035c785709a985341"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
