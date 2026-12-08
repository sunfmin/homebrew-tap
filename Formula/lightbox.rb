class Lightbox < Formula
  desc "The lightbox binary: parses a command into a Request, carries it to handle, prints its Answer"
  homepage "https://github.com/sunfmin/lightbox"
  version "0.1.62"

  on_macos do
    url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.62/lightbox-0.1.62-macos-universal.tar.gz"
    sha256 "f21cdc453f38465ea99a1b8213acfb6556b80d102f4da1db66fbaf1c2d374f55"
  end
  on_linux do
    on_arm do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.62/lightbox-0.1.62-linux-arm64.tar.gz"
      sha256 "4369db43d5d212cf4236cb3be41cb82dd375068c86a7eb4b48c1a1e0e40b11c0"
    end
    on_intel do
      url "https://github.com/sunfmin/homebrew-tap/releases/download/lightbox-v0.1.62/lightbox-0.1.62-linux-x86_64.tar.gz"
      sha256 "199ebd5fae8293d9cc162890474fbb3dd0f8261d7fc0a259cfb15f0c2ff3bd13"
    end
  end

  def install
    bin.install "lightbox"
  end

  test do
    assert_equal "lightbox #{version}", shell_output("#{bin}/lightbox --version").strip
  end
end
