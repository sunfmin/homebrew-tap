class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.51"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.51/lightbox-0.1.51-macos-universal.tar.gz"
    sha256 "0d85e05267c1b4025144b7b9b4310cd376f532fcea227c8ca5b8bd7a97460728"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.51/lightbox-0.1.51-linux-arm64.tar.gz"
      sha256 "e86e1d910096172f2fb9303c5b1d77291620953ad7f6351bc42483c3d400bbb1"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.51/lightbox-0.1.51-linux-x86_64.tar.gz"
      sha256 "8b8f1590ff0ec252006ecd5005e686d795363d663bc4308b48a9cac773373a0a"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
