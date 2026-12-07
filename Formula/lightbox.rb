class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.49"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.49/lightbox-0.1.49-macos-universal.tar.gz"
    sha256 "e7858956f2f359275dcef42a06c78448ce87d4cb4f61222b1dc026257c74f5a5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.49/lightbox-0.1.49-linux-arm64.tar.gz"
      sha256 "0d21fa4679e1913c1e4a56bc25bab5df75f1193bc2f801c881a49cc95d2a3559"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.49/lightbox-0.1.49-linux-x86_64.tar.gz"
      sha256 "745042c5f7f408b81205c97b7ae6b876eb3aa3c21fab1c0e910927ff38afcdb8"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
