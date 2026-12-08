class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.71"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.71/lightbox-0.1.71-macos-universal.tar.gz"
    sha256 "4d7d9d50a41a138ed98dfd12aebfe2495233935640b886ba2ffe4783f83663cf"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.71/lightbox-0.1.71-linux-arm64.tar.gz"
      sha256 "b7fc8766c9c0b30356e97a9cb4b8bc2dede0a5d075a24e4c8b310646bf96ff59"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.71/lightbox-0.1.71-linux-x86_64.tar.gz"
      sha256 "e99ec5381e95d19a64cf54066b0d69993e886e6b512aab130be4698d53caacfd"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
