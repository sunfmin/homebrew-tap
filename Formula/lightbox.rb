class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.98"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.98/lightbox-0.1.98-macos-universal.tar.gz"
    sha256 "63f0b0b88b82b872e001f13eacefcd6a818dc35543fc3a92bad12b22edf7c5ca"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.98/lightbox-0.1.98-linux-arm64.tar.gz"
      sha256 "30d8337480573e6f354a0a16a42fa151606243737a64f8852ddcc9a546e27488"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.98/lightbox-0.1.98-linux-x86_64.tar.gz"
      sha256 "ca93107c12651d17305fc3191762b922e7ea32964cd05d0ea0135b5b551ea0d5"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
