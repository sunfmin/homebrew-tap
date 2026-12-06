class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.15"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.15/lightbox-0.1.15-macos-universal.tar.gz"
    sha256 "d23cdc08055f427eadf2fa709cff64e2af64a6a8707ce98a5c939e89e04e2e9e"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.15/lightbox-0.1.15-linux-arm64.tar.gz"
      sha256 "e97834807ba68b31cdb96b476509af0eb2cea349dfea2cf10a2f7f258f99b984"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.15/lightbox-0.1.15-linux-x86_64.tar.gz"
      sha256 "fe291905c45ada57c351c4e52fde65d091a6478dd76d0087434f4bf07e7e8cb6"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
