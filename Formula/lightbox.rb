class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.65"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.65/lightbox-0.1.65-macos-universal.tar.gz"
    sha256 "43210aad1c9a7988bbc1fc90a6cee65aff36a93547d46617ad736b0f039c8639"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.65/lightbox-0.1.65-linux-arm64.tar.gz"
      sha256 "40b7bbaac06bd42e60942a2d22c14e11f5a95e20961ab0e116991a75bb8d4062"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.65/lightbox-0.1.65-linux-x86_64.tar.gz"
      sha256 "6cc96cc88959991e57982a973fad06c2ac14ee6436964c4c8120c494897db844"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
