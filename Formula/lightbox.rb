class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.40"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.40/lightbox-0.1.40-macos-universal.tar.gz"
    sha256 "e34f7bb75849142e7fede65af9e73279aad2b573ad697874f3592163ff069884"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.40/lightbox-0.1.40-linux-arm64.tar.gz"
      sha256 "ad8ac3e7d7257dfdca74ebcbdfe93383f827e3b34596985f2e5ca3fb4f2eb7ad"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.40/lightbox-0.1.40-linux-x86_64.tar.gz"
      sha256 "ffa26165a48a796ec21fd511e18f2ccfbe81243d7ff97b555870f683b83640cc"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
