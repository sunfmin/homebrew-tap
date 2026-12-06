class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.25"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.25/lightbox-0.1.25-macos-universal.tar.gz"
    sha256 "00a67816095558d95120e8bdfb8fab632b998d914e11f8a44af52ab220852860"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.25/lightbox-0.1.25-linux-arm64.tar.gz"
      sha256 "d3013c9ad041637627eeb068826c3adb4bc04ddc99d501118d1fa023a7aff2e4"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.25/lightbox-0.1.25-linux-x86_64.tar.gz"
      sha256 "fbb6b56443bb03b967880d42da0a7bdf4a621337ad2de0d72b8fe036eedc2845"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
