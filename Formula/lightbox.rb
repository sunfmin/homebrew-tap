class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.119"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.119/lightbox-0.1.119-macos-universal.tar.gz"
    sha256 "6b445772c939a15da5a02b536b1680ce6517b6e5764181bab2fa6243aaa0caf5"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.119/lightbox-0.1.119-linux-arm64.tar.gz"
      sha256 "fb902df13603d4b36a07a46293528bbb7cebe57c5dee080da03b119502c237ff"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.119/lightbox-0.1.119-linux-x86_64.tar.gz"
      sha256 "0aa6c3fdcfb2fce2b34b9ed32d1189a0155e3d1ec22c75117709e008b2067d40"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
