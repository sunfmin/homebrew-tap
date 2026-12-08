class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.59"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.59/lightbox-0.1.59-macos-universal.tar.gz"
    sha256 "1cef8f4a8c903538ca3f75b2458d64b126678bf4b6007de5290efe1da6fbb1ef"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.59/lightbox-0.1.59-linux-arm64.tar.gz"
      sha256 "eeeaf6b4c6c35ed5b608dbfd3fd4abf0a27089ae95859c5b6ea604c03c14a373"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.59/lightbox-0.1.59-linux-x86_64.tar.gz"
      sha256 "2a52f2da28706c01d326bacb3340f3b2a7348020d8ace92a494e94082af6cb69"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
