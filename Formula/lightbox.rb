class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.104"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.104/lightbox-0.1.104-macos-universal.tar.gz"
    sha256 "a193d21053aa07fbd6047f7051dab73b2bf3e3a1440fdb63b0bd91dc069f8a8d"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.104/lightbox-0.1.104-linux-arm64.tar.gz"
      sha256 "fdcc3321b4193407b5c61c86c384d3f16c869d38961c5a8e55eccb198a3e9fb3"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.104/lightbox-0.1.104-linux-x86_64.tar.gz"
      sha256 "5f90e2ce4d041aa0cae27b32cc285ee206d20e82ca2c5a9e154420829f0cb4ac"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
