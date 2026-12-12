class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.109"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.109/lightbox-0.1.109-macos-universal.tar.gz"
    sha256 "fba9d3990b33ace1610243b199a8dff1c5f24ace428fa925b7c0d0c76ebc6569"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.109/lightbox-0.1.109-linux-arm64.tar.gz"
      sha256 "9fe928038d0c96b3f9364793189ccbd282a16693501b2c171c5f8a386c2cc5b9"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.109/lightbox-0.1.109-linux-x86_64.tar.gz"
      sha256 "48984514c9b3f45e6562d018b7ce323fdcdee7046cd10fc2844581470b0d513b"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
