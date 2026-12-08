class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.63"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.63/lightbox-0.1.63-macos-universal.tar.gz"
    sha256 "8cacd977a09f91ec8c990caae2d4fe3b304fac06fff285ec531f2c4b94807f6d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.63/lightbox-0.1.63-linux-arm64.tar.gz"
      sha256 "9a236f0a7b81d890bb9212a8b23cddabf36b0ae4265ce11016c1ee3f59b47060"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.63/lightbox-0.1.63-linux-x86_64.tar.gz"
      sha256 "339e45a2d304726ea77a62bcf022b74a4d422bbcf465df58d86b46be66969336"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
