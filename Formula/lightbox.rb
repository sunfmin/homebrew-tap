class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.100"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.100/lightbox-0.1.100-macos-universal.tar.gz"
    sha256 "d53341bdac4fa7e47353001363b1c37cc261a9a7cb3ab5ba133957db99f0af24"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.100/lightbox-0.1.100-linux-arm64.tar.gz"
      sha256 "6b0929caeb5640964c3dba8695c53254cf2e451e938856ddec2ddd248a834e20"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.100/lightbox-0.1.100-linux-x86_64.tar.gz"
      sha256 "4dda9e6ef5a3d040ac11e7081def632103416c284ff58d270f27fd438b1de149"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
