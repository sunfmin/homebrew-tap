class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.31"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.31/lightbox-0.1.31-macos-universal.tar.gz"
    sha256 "f826f0a6c8c738b18819c0465e562a39a1450aca1a8f6e67295624d950271ebd"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.31/lightbox-0.1.31-linux-arm64.tar.gz"
      sha256 "ee6ddca614a186fff588a0edc715b9cdd56ec0d6f98c61b13892aa03980f8835"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.31/lightbox-0.1.31-linux-x86_64.tar.gz"
      sha256 "f295e2b1a242fa17cd7eeb797f8e498e0067dfbbd79f554358089748310668fb"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
