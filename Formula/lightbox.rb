class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.35"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.35/lightbox-0.1.35-macos-universal.tar.gz"
    sha256 "702f8c06fdda41e98f69856493c807a73247779999ae80317ddb983893e80083"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.35/lightbox-0.1.35-linux-arm64.tar.gz"
      sha256 "0ac2227bfcc2161605c5c8ec11e52245a05b22fe1c74199c3f0d8d12dac98567"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.35/lightbox-0.1.35-linux-x86_64.tar.gz"
      sha256 "94d80fa07421ccbb480fc6f37816846b20e8a025efa974f33eb4180994dce68e"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
