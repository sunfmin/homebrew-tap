class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.33"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.33/lightbox-0.1.33-macos-universal.tar.gz"
    sha256 "cfac5c5a3793f08ce3bead1e7dfbd7d0b8919d6215d05110e9442a48d660488f"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.33/lightbox-0.1.33-linux-arm64.tar.gz"
      sha256 "1214d3d97379efa8eeda73c0004164fabf53622aee1cce4f255dc8994158b6e4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.33/lightbox-0.1.33-linux-x86_64.tar.gz"
      sha256 "3158d7b985d28a859bb05b465f2f7373b6b8762913b4a7317b28bfd233eb7caa"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
